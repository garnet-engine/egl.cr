require "./lib_egl"

module EGL
  # A small offscreen GLES 3 host. Window/native-activity hosts are independent.
  class Context
    # Makes an offscreen GLES 3 context current for the duration of the block.
    #
    # The default platform is surfaceless Mesa. *width* and *height* specify
    # the positive pixel dimensions of the pbuffer.
    def self.open(width : Int32, height : Int32, platform = LibEGL::PLATFORM_SURFACELESS_MESA, native_display = Pointer(Void).null, &)
      raise ArgumentError.new("Surface dimensions must be positive") unless width > 0 && height > 0
      display = LibEGL.get_platform_display(platform, native_display, nil)
      raise "EGL display creation failed" if display.null?
      checked(LibEGL.initialize(display, out major, out minor))
      context = Pointer(Void).null
      surface = Pointer(Void).null
      begin
        checked(LibEGL.bind_api(LibEGL::OPENGL_ES_API))
        attrs = StaticArray[LibEGL::SURFACE_TYPE, LibEGL::PBUFFER_BIT, LibEGL::RENDERABLE_TYPE, LibEGL::OPENGL_ES3_BIT,
          LibEGL::RED_SIZE, 8, LibEGL::GREEN_SIZE, 8, LibEGL::BLUE_SIZE, 8, LibEGL::ALPHA_SIZE, 8, LibEGL::NONE]
        checked(LibEGL.choose_config(display, attrs.to_unsafe, out config, 1, out count))
        raise "No EGL GLES 3 configuration" if count == 0
        surface_attrs = StaticArray[LibEGL::WIDTH, width, LibEGL::HEIGHT, height, LibEGL::NONE]
        surface = LibEGL.create_pbuffer_surface(display, config, surface_attrs.to_unsafe)
        raise "EGL pbuffer creation failed" if surface.null?
        context_attrs = StaticArray[LibEGL::CONTEXT_CLIENT_VERSION, 3, LibEGL::NONE]
        context = LibEGL.create_context(display, config, nil, context_attrs.to_unsafe)
        raise "EGL GLES 3 context creation failed" if context.null?
        checked(LibEGL.make_current(display, surface, surface, context))
        yield
      ensure
        LibEGL.make_current(display, nil, nil, nil)
        LibEGL.destroy_context(display, context) unless context.null?
        LibEGL.destroy_surface(display, surface) unless surface.null?
        LibEGL.terminate(display)
      end
    end

    private def self.checked(result : UInt32)
      raise "EGL operation failed (0x#{LibEGL.get_error.to_s(16)})" if result == 0
    end
  end
end
