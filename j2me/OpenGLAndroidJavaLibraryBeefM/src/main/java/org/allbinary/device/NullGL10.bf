// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot 
//   
namespace AllBinary
{

    public class NullGL10 : GL10
    {
        public static NullGL10 NULL_GL10;

        static this()
        {
            NullGL10.NULL_GL10 = new NullGL10();
        }

        public this()
        {
        }
    

        public virtual void glActiveTexture(int32 texture)
        {
        return;
        }
    

        public virtual void glAlphaFunc(int32 func, float ref_)
        {
        return;
        }
    

        public virtual void glAlphaFuncx(int32 func, int32 ref_)
        {
        }
    

        public virtual void glBindTexture(int32 target, int32 texture)
        {
        return;
        }
    

        public virtual void glBlendFunc(int32 sfactor, int32 dfactor)
        {
        return;
        }
    

        public virtual void glClear(int32 mask)
        {
        return;
        }
    

        public virtual void glClearColor(float red, float green, float blue, float alpha)
        {
        return;
        }
    

        public virtual void glClearColorx(int32 red, int32 green, int32 blue, int32 alpha)
        {
        }
    

        public virtual void glClearDepthf(float depth)
        {
        return;
        }
    

        public virtual void glClearDepthx(int32 depth)
        {
        }
    

        public virtual void glClearStencil(int32 s)
        {
        return;
        }
    

        public virtual void glClientActiveTexture(int32 texture)
        {
        return;
        }
    

        public virtual void glColor4f(float red, float green, float blue, float alpha)
        {
        return;
        }
    

        public virtual void glColor4x(int32 red, int32 green, int32 blue, int32 alpha)
        {
        }
    

        public virtual void glColorMask(bool red, bool green, bool blue, bool alpha)
        {
        return;
        }
    

        public virtual void glColorPointer(int32 size, int32 type, int32 stride, Buffer pointer)
        {
        return;
        }
    

        public virtual void glCompressedTexImage2D(int32 target, int32 level, int32 internalformat, int32 width, int32 height, int32 border, int32 imageSize, Buffer data)
        {
        return;
        }
    

        public virtual void glCompressedTexSubImage2D(int32 target, int32 level, int32 xoffset, int32 yoffset, int32 width, int32 height, int32 format, int32 imageSize, Buffer data)
        {
        return;
        }
    

        public virtual void glCopyTexImage2D(int32 target, int32 level, int32 internalformat, int32 x, int32 y, int32 width, int32 height, int32 border)
        {
        return;
        }
    

        public virtual void glCopyTexSubImage2D(int32 target, int32 level, int32 xoffset, int32 yoffset, int32 x, int32 y, int32 width, int32 height)
        {
        return;
        }
    

        public virtual void glCullFace(int32 mode)
        {
        return;
        }
    

        public virtual void glDeleteTextures(int32 n, int32[] textures, int32 offset)
        {
        return;
        }
    

        public virtual void glDeleteTextures(int32 n, IntBuffer textures)
        {
        return;
        }
    

        public virtual void glDepthFunc(int32 func)
        {
        return;
        }
    

        public virtual void glDepthMask(bool flag)
        {
        return;
        }
    

        public virtual void glDepthRangef(float zNear, float zFar)
        {
        return;
        }
    

        public virtual void glDepthRangex(int32 zNear, int32 zFar)
        {
        }
    

        public virtual void glDisable(int32 cap)
        {
        return;
        }
    

        public virtual void glDisableClientState(int32 array)
        {
        return;
        }
    

        public virtual void glDrawArrays(int32 mode, int32 first, int32 count)
        {
        return;
        }
    

        public virtual void glDrawElements(int32 mode, int32 count, int32 type, Buffer indices)
        {
        return;
        }
    

        public virtual void glEnable(int32 cap)
        {
        return;
        }
    

        public virtual void glEnableClientState(int32 array)
        {
        return;
        }
    

        public virtual void glFinish()
        {
        return;
        }
    

        public virtual void glFlush()
        {
        return;
        }
    

        public virtual void glFogf(int32 pname, float param)
        {
        return;
        }
    

        public virtual void glFogfv(int32 pname, float[] params_, int32 offset)
        {
        return;
        }
    

        public virtual void glFogfv(int32 pname, FloatBuffer params_)
        {
        return;
        }
    

        public virtual void glFogx(int32 pname, int32 param)
        {
        }
    

        public virtual void glFogxv(int32 pname, int32[] params_, int32 offset)
        {
        }
    

        public virtual void glFogxv(int32 pname, IntBuffer params_)
        {
        }
    

        public virtual void glFrontFace(int32 mode)
        {
        return;
        }
    

        public virtual void glFrustumf(float left, float right, float bottom, float top, float zNear, float zFar)
        {
        return;
        }
    

        public virtual void glFrustumx(int32 left, int32 right, int32 bottom, int32 top, int32 zNear, int32 zFar)
        {
        }
    

        public virtual void glGenTextures(int32 n, int32[] textures, int32 offset)
        {
        return;
        }
    

        public virtual void glGenTextures(int32 n, IntBuffer textures)
        {
        return;
        }
    

        public virtual int32 glGetError()
        {
        return 0;
        }
    

        public virtual void glGetIntegerv(int32 pname, int32[] params_, int32 offset)
        {
        return;
        }
    

        public virtual void glGetIntegerv(int32 pname, IntBuffer params_)
        {
        return;
        }
    

        public virtual String glGetString(int32 name)
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual void glHint(int32 target, int32 mode)
        {
        return;
        }
    

        public virtual void glLightModelf(int32 pname, float param)
        {
        return;
        }
    

        public virtual void glLightModelfv(int32 pname, float[] params_, int32 offset)
        {
        return;
        }
    

        public virtual void glLightModelfv(int32 pname, FloatBuffer params_)
        {
        return;
        }
    

        public virtual void glLightModelx(int32 pname, int32 param)
        {
        }
    

        public virtual void glLightModelxv(int32 pname, int32[] params_, int32 offset)
        {
        }
    

        public virtual void glLightModelxv(int32 pname, IntBuffer params_)
        {
        }
    

        public virtual void glLightf(int32 light, int32 pname, float param)
        {
        return;
        }
    

        public virtual void glLightfv(int32 light, int32 pname, float[] params_, int32 offset)
        {
        return;
        }
    

        public virtual void glLightfv(int32 light, int32 pname, FloatBuffer params_)
        {
        return;
        }
    

        public virtual void glLightx(int32 light, int32 pname, int32 param)
        {
        }
    

        public virtual void glLightxv(int32 light, int32 pname, int32[] params_, int32 offset)
        {
        }
    

        public virtual void glLightxv(int32 light, int32 pname, IntBuffer params_)
        {
        }
    

        public virtual void glLineWidth(float width)
        {
        return;
        }
    

        public virtual void glLineWidthx(int32 width)
        {
        }
    

        public virtual void glLoadIdentity()
        {
        return;
        }
    

        public virtual void glLoadMatrixf(float[] m, int32 offset)
        {
        return;
        }
    

        public virtual void glLoadMatrixf(FloatBuffer m)
        {
        return;
        }
    

        public virtual void glLoadMatrixx(int32[] m, int32 offset)
        {
        }
    

        public virtual void glLoadMatrixx(IntBuffer m)
        {
        }
    

        public virtual void glLogicOp(int32 opcode)
        {
        return;
        }
    

        public virtual void glMaterialf(int32 face, int32 pname, float param)
        {
        return;
        }
    

        public virtual void glMaterialfv(int32 face, int32 pname, float[] params_, int32 offset)
        {
        return;
        }
    

        public virtual void glMaterialfv(int32 face, int32 pname, FloatBuffer params_)
        {
        return;
        }
    

        public virtual void glMaterialx(int32 face, int32 pname, int32 param)
        {
        }
    

        public virtual void glMaterialxv(int32 face, int32 pname, int32[] params_, int32 offset)
        {
        }
    

        public virtual void glMaterialxv(int32 face, int32 pname, IntBuffer params_)
        {
        }
    

        public virtual void glMatrixMode(int32 mode)
        {
        return;
        }
    

        public virtual void glMultMatrixf(float[] m, int32 offset)
        {
        return;
        }
    

        public virtual void glMultMatrixf(FloatBuffer m)
        {
        return;
        }
    

        public virtual void glMultMatrixx(int32[] m, int32 offset)
        {
        }
    

        public virtual void glMultMatrixx(IntBuffer m)
        {
        }
    

        public virtual void glMultiTexCoord4f(int32 target, float s, float t, float r, float q)
        {
        return;
        }
    

        public virtual void glMultiTexCoord4x(int32 target, int32 s, int32 t, int32 r, int32 q)
        {
        }
    

        public virtual void glNormal3f(float nx, float ny, float nz)
        {
        return;
        }
    

        public virtual void glNormal3x(int32 nx, int32 ny, int32 nz)
        {
        }
    

        public virtual void glNormalPointer(int32 type, int32 stride, Buffer pointer)
        {
        return;
        }
    

        public virtual void glOrthof(float left, float right, float bottom, float top, float zNear, float zFar)
        {
        return;
        }
    

        public virtual void glOrthox(int32 left, int32 right, int32 bottom, int32 top, int32 zNear, int32 zFar)
        {
        }
    

        public virtual void glPixelStorei(int32 pname, int32 param)
        {
        return;
        }
    

        public virtual void glPointSize(float size)
        {
        return;
        }
    

        public virtual void glPointSizex(int32 size)
        {
        }
    

        public virtual void glPolygonOffset(float factor, float units)
        {
        return;
        }
    

        public virtual void glPolygonOffsetx(int32 factor, int32 units)
        {
        }
    

        public virtual void glPopMatrix()
        {
        return;
        }
    

        public virtual void glPushMatrix()
        {
        return;
        }
    

        public virtual void glReadPixels(int32 x, int32 y, int32 width, int32 height, int32 format, int32 type, Buffer pixels)
        {
        return;
        }
    

        public virtual void glRotatef(float angle, float x, float y, float z)
        {
        return;
        }
    

        public virtual void glRotatex(int32 angle, int32 x, int32 y, int32 z)
        {
        return;
        }
    

        public virtual void glSampleCoverage(float value, bool invert)
        {
        return;
        }
    

        public virtual void glSampleCoveragex(int32 value, bool invert)
        {
        }
    

        public virtual void glScalef(float x, float y, float z)
        {
        return;
        }
    

        public virtual void glScalex(int32 x, int32 y, int32 z)
        {
        return;
        }
    

        public virtual void glScissor(int32 x, int32 y, int32 width, int32 height)
        {
        return;
        }
    

        public virtual void glShadeModel(int32 mode)
        {
        return;
        }
    

        public virtual void glStencilFunc(int32 func, int32 ref_, int32 mask)
        {
        return;
        }
    

        public virtual void glStencilMask(int32 mask)
        {
        return;
        }
    

        public virtual void glStencilOp(int32 fail, int32 zfail, int32 zpass)
        {
        return;
        }
    

        public virtual void glTexCoordPointer(int32 size, int32 type, int32 stride, Buffer pointer)
        {
        return;
        }
    

        public virtual void glTexEnvf(int32 target, int32 pname, float param)
        {
        return;
        }
    

        public virtual void glTexEnvfv(int32 target, int32 pname, float[] params_, int32 offset)
        {
        return;
        }
    

        public virtual void glTexEnvfv(int32 target, int32 pname, FloatBuffer params_)
        {
        return;
        }
    

        public virtual void glTexEnvx(int32 target, int32 pname, int32 param)
        {
        }
    

        public virtual void glTexEnvxv(int32 target, int32 pname, int32[] params_, int32 offset)
        {
        }
    

        public virtual void glTexEnvxv(int32 target, int32 pname, IntBuffer params_)
        {
        }
    

        public virtual void glTexImage2D(int32 target, int32 level, int32 internalformat, int32 width, int32 height, int32 border, int32 format, int32 type, Buffer pixels)
        {
        return;
        }
    

        public virtual void glTexParameterf(int32 target, int32 pname, float param)
        {
        return;
        }
    

        public virtual void glTexParameterx(int32 target, int32 pname, int32 param)
        {
        }
    

        public virtual void glTexSubImage2D(int32 target, int32 level, int32 xoffset, int32 yoffset, int32 width, int32 height, int32 format, int32 type, Buffer pixels)
        {
        return;
        }
    

        public virtual void glTranslatef(float x, float y, float z)
        {
        return;
        }
    

        public virtual void glTranslatex(int32 x, int32 y, int32 z)
        {
        }
    

        public virtual void glVertexPointer(int32 size, int32 type, int32 stride, Buffer pointer)
        {
        return;
        }
    

        public virtual void glViewport(int32 x, int32 y, int32 width, int32 height)
        {
        return;
        }
    }
}

