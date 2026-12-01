// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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

    public class JOGL10 : GL10
    {
        public String RED;
        public String GREEN;
        public String BLUE;
        public String ALPHA;
        public String PNAME;
        public String _PNAME;
        public String PARAM;
        public String PARAMS;
        public String LIGHT;
        public String FACE;
        public String TARGET;
        public GL2 gl10;
        public GLU glu;
        public int32 GL_LINE;
        public int32 GL_QUAD_STRIP;

        public void jfields_JOGL10()
        {
            this.RED = "red: ";
            this.GREEN = " green: ";
            this.BLUE = " blue: ";
            this.ALPHA = " alpha: ";
            this.PNAME = "pname: ";
            this._PNAME = " pname: ";
            this.PARAM = " param: ";
            this.PARAMS = " params: ";
            this.LIGHT = "light: ";
            this.FACE = "face: ";
            this.TARGET = "target: ";
        }
    

        public this(GL gl, GL2 gl2)
        {
            this.jfields_JOGL10();
        this.gl10 = gl2;
        this.glu = GLU.createGLU(this.gl10);
        this.GL_LINE = GL2.GL_LINE;
        this.GL_QUAD_STRIP = GL2.GL_QUAD_STRIP;
        }
    

        public virtual GL2 getJOGLGL()
        {
        return this.gl10;
        }
    

        public virtual void glActiveTexture(int32 texture)
        {
        this.gl10.glActiveTexture(texture);
        }
    

        public virtual void glAlphaFunc(int32 func, float ref_)
        {
        this.gl10.glAlphaFunc(func, ref_);
        }
    

        public virtual void glBindTexture(int32 target, int32 texture)
        {
        this.gl10.glBindTexture(target, texture);
        }
    

        public virtual void glBlendFunc(int32 sfactor, int32 dfactor)
        {
        this.gl10.glBlendFunc(sfactor, dfactor);
        }
    

        public virtual void glClear(int32 mask)
        {
        this.gl10.glClear(mask);
        }
    

        public virtual void glClearColor(float red, float green, float blue, float alpha)
        {
        this.gl10.glClearColor(red, green, blue, alpha);
        }
    

        public virtual void glClearDepthf(float depth)
        {
        this.gl10.glClearDepthf(depth);
        }
    

        public virtual void glClearStencil(int32 s)
        {
        this.gl10.glClearStencil(s);
        }
    

        public virtual void glClientActiveTexture(int32 texture)
        {
        this.gl10.glClientActiveTexture(texture);
        }
    

        public virtual void glColor4f(float red, float green, float blue, float alpha)
        {
        this.gl10.glColor4f(red, green, blue, alpha);
        }
    

        public virtual void glColorMask(bool red, bool green, bool blue, bool alpha)
        {
        this.gl10.glColorMask(red, green, blue, alpha);
        }
    

        public virtual void glColorPointer(int32 size, int32 type, int32 stride, Buffer pointer)
        {
        this.gl10.glColorPointer(size, type, stride, pointer);
        }
    

        public virtual void glCompressedTexImage2D(int32 target, int32 level, int32 internalformat, int32 width, int32 height, int32 border, int32 imageSize, Buffer data)
        {
        this.gl10.glCompressedTexImage2D(target, level, internalformat, width, height, border, imageSize, data);
        }
    

        public virtual void glCompressedTexSubImage2D(int32 target, int32 level, int32 xoffset, int32 yoffset, int32 width, int32 height, int32 format, int32 imageSize, Buffer data)
        {
        this.gl10.glCompressedTexSubImage2D(target, level, xoffset, yoffset, width, height, format, imageSize, data);
        }
    

        public virtual void glCopyTexImage2D(int32 target, int32 level, int32 internalformat, int32 x, int32 y, int32 width, int32 height, int32 border)
        {
        this.gl10.glCopyTexImage2D(target, level, internalformat, x, y, width, height, border);
        }
    

        public virtual void glCopyTexSubImage2D(int32 target, int32 level, int32 xoffset, int32 yoffset, int32 x, int32 y, int32 width, int32 height)
        {
        this.gl10.glCopyTexSubImage2D(target, level, xoffset, yoffset, x, y, width, height);
        }
    

        public virtual void glCullFace(int32 mode)
        {
        this.gl10.glCullFace(mode);
        }
    

        public virtual void glDeleteTextures(int32 n, int32[] textures, int32 offset)
        {
        this.gl10.glDeleteTextures(n, textures, offset);
        }
    

        public virtual void glDeleteTextures(int32 n, IntBuffer textures)
        {
        this.gl10.glDeleteTextures(n, textures);
        }
    

        public virtual void glDepthFunc(int32 func)
        {
        this.gl10.glDepthFunc(func);
        }
    

        public virtual void glDepthMask(bool flag)
        {
        this.gl10.glDepthMask(flag);
        }
    

        public virtual void glDepthRangef(float zNear, float zFar)
        {
        this.gl10.glDepthRangef(zNear, zFar);
        }
    

        public virtual void glDisable(int32 cap)
        {
        this.gl10.glDisable(cap);
        }
    

        public virtual void glDisableClientState(int32 array)
        {
        this.gl10.glDisableClientState(array);
        }
    

        public virtual void glDrawArrays(int32 mode, int32 first, int32 count)
        {
        this.gl10.glDrawArrays(mode, first, count);
        }
    

        public virtual void glDrawElements(int32 mode, int32 count, int32 type, Buffer indices)
        {
        this.gl10.glDrawElements(mode, count, type, indices);
        }
    

        public virtual void glEnable(int32 cap)
        {
        this.gl10.glEnable(cap);
        }
    

        public virtual void glEnableClientState(int32 array)
        {
        this.gl10.glEnableClientState(array);
        }
    

        public virtual void glFinish()
        {
        this.gl10.glFinish();
        }
    

        public virtual void glFlush()
        {
        this.gl10.glFlush();
        }
    

        public virtual void glFogf(int32 pname, float param)
        {
        this.gl10.glFogf(pname, param);
        }
    

        public virtual void glFogfv(int32 pname, float[] params_, int32 offset)
        {
        this.gl10.glFogfv(pname, params_, offset);
        }
    

        public virtual void glFogfv(int32 pname, FloatBuffer params_)
        {
        this.gl10.glFogfv(pname, params_);
        }
    

        public virtual void glFrontFace(int32 mode)
        {
        this.gl10.glFrontFace(mode);
        }
    

        public virtual void glFrustumf(float left, float right, float bottom, float top, float zNear, float zFar)
        {
        this.gl10.glFrustumf(left, right, bottom, top, zNear, zFar);
        }
    

        public virtual void glGenTextures(int32 n, int32[] textures, int32 offset)
        {
        this.gl10.glGenTextures(n, textures, offset);
        }
    

        public virtual void glGenTextures(int32 n, IntBuffer textures)
        {
        this.gl10.glGenTextures(n, textures);
        }
    

        public virtual int32 glGetError()
        {
        return this.gl10.glGetError();
        }
    

        public virtual void glGetIntegerv(int32 pname, int32[] params_, int32 offset)
        {
        this.gl10.glGetIntegerv(pname, params_, offset);
        }
    

        public virtual void glGetIntegerv(int32 pname, IntBuffer params_)
        {
        this.gl10.glGetIntegerv(pname, params_);
        }
    

        public virtual String glGetString(int32 name)
        {
        return this.gl10.glGetString(name);
        }
    

        public virtual void glHint(int32 target, int32 mode)
        {
        this.gl10.glHint(target, mode);
        }
    

        public virtual void glLightModelf(int32 pname, float param)
        {
        this.gl10.glLightModelf(pname, param);
        }
    

        public virtual void glLightModelfv(int32 pname, float[] params_, int32 offset)
        {
        this.gl10.glLightModelfv(pname, params_, offset);
        }
    

        public virtual void glLightModelfv(int32 pname, FloatBuffer params_)
        {
        this.gl10.glLightModelfv(pname, params_);
        }
    

        public virtual void glLightf(int32 light, int32 pname, float param)
        {
        this.gl10.glLightf(light, pname, param);
        }
    

        public virtual void glLightfv(int32 light, int32 pname, float[] params_, int32 offset)
        {
        this.gl10.glLightfv(light, pname, params_, offset);
        }
    

        public virtual void glLightfv(int32 light, int32 pname, FloatBuffer params_)
        {
        this.gl10.glLightfv(light, pname, params_);
        }
    

        public virtual void glLineWidth(float width)
        {
        this.gl10.glLineWidth(width);
        }
    

        public virtual void glLoadIdentity()
        {
        this.gl10.glLoadIdentity();
        }
    

        public virtual void glLoadMatrixf(float[] m, int32 offset)
        {
        this.gl10.glLoadMatrixf(m, offset);
        }
    

        public virtual void glLoadMatrixf(FloatBuffer m)
        {
        this.gl10.glLoadMatrixf(m);
        }
    

        public virtual void glLogicOp(int32 opcode)
        {
        this.gl10.glLogicOp(opcode);
        }
    

        public virtual void glMaterialf(int32 face, int32 pname, float param)
        {
        this.gl10.glMaterialf(face, pname, param);
        }
    

        public virtual void glMaterialfv(int32 face, int32 pname, float[] params_, int32 offset)
        {
        this.gl10.glMaterialfv(face, pname, params_, offset);
        }
    

        public virtual void glMaterialfv(int32 face, int32 pname, FloatBuffer params_)
        {
        this.gl10.glMaterialfv(face, pname, params_);
        }
    

        public virtual void glMatrixMode(int32 mode)
        {
        this.gl10.glMatrixMode(mode);
        }
    

        public virtual void glMultMatrixf(float[] m, int32 offset)
        {
        this.gl10.glMultMatrixf(m, offset);
        }
    

        public virtual void glMultMatrixf(FloatBuffer m)
        {
        this.gl10.glMultMatrixf(m);
        }
    

        public virtual void glMultiTexCoord4f(int32 target, float s, float t, float r, float q)
        {
        this.gl10.glMultiTexCoord4f(target, s, t, r, q);
        }
    

        public virtual void glNormal3f(float nx, float ny, float nz)
        {
        this.gl10.glNormal3f(nx, ny, nz);
        }
    

        public virtual void glNormalPointer(int32 type, int32 stride, Buffer pointer)
        {
        this.gl10.glNormalPointer(type, stride, pointer);
        }
    

        public virtual void glOrthof(float left, float right, float bottom, float top, float zNear, float zFar)
        {
        this.gl10.glOrthof(left, right, bottom, top, zNear, zFar);
        }
    

        public virtual void glPixelStorei(int32 pname, int32 param)
        {
        this.gl10.glPixelStorei(pname, param);
        }
    

        public virtual void glPointSize(float size)
        {
        this.gl10.glPointSize(size);
        }
    

        public virtual void glPolygonOffset(float factor, float units)
        {
        this.gl10.glPolygonOffset(factor, units);
        }
    

        public virtual void glPopMatrix()
        {
        this.gl10.glPopMatrix();
        }
    

        public virtual void glPushMatrix()
        {
        this.gl10.glPushMatrix();
        }
    

        public virtual void glReadPixels(int32 x, int32 y, int32 width, int32 height, int32 format, int32 type, Buffer pixels)
        {
        this.gl10.glReadPixels(x, y, width, height, format, type, pixels);
        }
    

        public virtual void glRotatef(float angle, float x, float y, float z)
        {
        this.gl10.glRotatef(angle, x, y, z);
        }
    

        public virtual void glRotatex(int32 angle, int32 x, int32 y, int32 z)
        {
        this.gl10.glRotatef(angle, x, y, z);
        }
    

        public virtual void glSampleCoverage(float value, bool invert)
        {
        this.gl10.glSampleCoverage(value, invert);
        }
    

        public virtual void glScalef(float x, float y, float z)
        {
        this.gl10.glScalef(x, y, z);
        }
    

        public virtual void glScalex(int32 x, int32 y, int32 z)
        {
        this.gl10.glScalef(x, y, z);
        }
    

        public virtual void glScissor(int32 x, int32 y, int32 width, int32 height)
        {
        this.gl10.glScissor(x, y, width, height);
        }
    

        public virtual void glShadeModel(int32 mode)
        {
        this.gl10.glShadeModel(mode);
        }
    

        public virtual void glStencilFunc(int32 func, int32 ref_, int32 mask)
        {
        this.gl10.glStencilFunc(func, ref_, mask);
        }
    

        public virtual void glStencilMask(int32 mask)
        {
        this.gl10.glStencilMask(mask);
        }
    

        public virtual void glStencilOp(int32 fail, int32 zfail, int32 zpass)
        {
        this.gl10.glStencilOp(fail, zfail, zpass);
        }
    

        public virtual void glTexCoordPointer(int32 size, int32 type, int32 stride, Buffer pointer)
        {
        this.gl10.glTexCoordPointer(size, type, stride, pointer);
        }
    

        public virtual void glTexEnvf(int32 target, int32 pname, float param)
        {
        this.gl10.glTexEnvf(target, pname, param);
        }
    

        public virtual void glTexEnvfv(int32 target, int32 pname, float[] params_, int32 offset)
        {
        this.gl10.glTexEnvfv(target, pname, params_, offset);
        }
    

        public virtual void glTexEnvfv(int32 target, int32 pname, FloatBuffer params_)
        {
        this.gl10.glTexEnvfv(target, pname, params_);
        }
    

        public virtual void glTexImage2D(int32 target, int32 level, int32 internalformat, int32 width, int32 height, int32 border, int32 format, int32 type, Buffer pixels)
        {
        this.gl10.glTexImage2D(target, level, internalformat, width, height, border, format, type, pixels);
        }
    

        public virtual void glTexParameterf(int32 target, int32 pname, float param)
        {
        this.gl10.glTexParameterf(target, pname, param);
        }
    

        public virtual void glTexParameteri(int32 target, int32 pname, int32 param)
        {
        this.gl10.glTexParameteri(target, pname, param);
        }
    

        public virtual void glTexSubImage2D(int32 target, int32 level, int32 xoffset, int32 yoffset, int32 width, int32 height, int32 format, int32 type, Buffer pixels)
        {
        this.gl10.glTexSubImage2D(target, level, xoffset, yoffset, width, height, format, type, pixels);
        }
    

        public virtual void glTranslatef(float x, float y, float z)
        {
        this.gl10.glTranslatef(x, y, z);
        }
    

        public virtual void glVertexPointer(int32 size, int32 type, int32 stride, Buffer pointer)
        {
        this.gl10.glVertexPointer(size, type, stride, pointer);
        }
    

        public virtual void glViewport(int32 x, int32 y, int32 width, int32 height)
        {
        this.gl10.glViewport(x, y, width, height);
        }
    

        public virtual void glBegin(int32 i)
        {
        this.gl10.glBegin(i);
        }
    

        public virtual void glEnd()
        {
        this.gl10.glEnd();
        }
    

        public virtual void glVertex3f(float f, float f2, float f3)
        {
        this.gl10.glVertex3f(f, f2, f3);
        }
    

        public virtual void glPolygonMode(int32 i, int32 i1)
        {
        this.gl10.glPolygonMode(i, i1);
        }
    }
}

