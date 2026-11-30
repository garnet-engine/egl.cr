@[Link("EGL")]
lib LibEGL
  NONE = 0x3038
  SURFACE_TYPE = 0x3033
  PBUFFER_BIT = 0x0001
  RENDERABLE_TYPE = 0x3040
  OPENGL_ES3_BIT = 0x0040
  RED_SIZE = 0x3024
  GREEN_SIZE = 0x3023
  BLUE_SIZE = 0x3022
  ALPHA_SIZE = 0x3021
  WIDTH = 0x3057
  HEIGHT = 0x3056
  CONTEXT_CLIENT_VERSION = 0x3098
  OPENGL_ES_API = 0x30A0_u32
  PLATFORM_SURFACELESS_MESA = 0x31DD_u32
  fun get_platform_display = eglGetPlatformDisplay(platform : UInt32, native_display : Void*, attributes : LibC::Long*) : Void*
  fun initialize = eglInitialize(display : Void*, major : Int32*, minor : Int32*) : UInt32
  fun terminate = eglTerminate(display : Void*) : UInt32
  fun bind_api = eglBindAPI(api : UInt32) : UInt32
  fun choose_config = eglChooseConfig(display : Void*, attributes : Int32*, configs : Void**, capacity : Int32, count : Int32*) : UInt32
  fun create_pbuffer_surface = eglCreatePbufferSurface(display : Void*, config : Void*, attributes : Int32*) : Void*
  fun create_context = eglCreateContext(display : Void*, config : Void*, share : Void*, attributes : Int32*) : Void*
  fun make_current = eglMakeCurrent(display : Void*, draw : Void*, read : Void*, context : Void*) : UInt32
  fun destroy_context = eglDestroyContext(display : Void*, context : Void*) : UInt32
  fun destroy_surface = eglDestroySurface(display : Void*, surface : Void*) : UInt32
  fun get_error = eglGetError : Int32
end
