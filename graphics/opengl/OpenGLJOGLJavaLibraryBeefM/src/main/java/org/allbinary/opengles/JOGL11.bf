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

    public class JOGL11 : JOGL10, GL11
    {
        public GL2 gl11;
    

        public this(GL gl) : this(gl, ((GL2)(Object)(gl)))
        {
        
        }
    

        public this(GL gl, GL2 gl2) : base(gl, gl2)
        {
        
        this.gl11 = this.getJOGLGL();
        }
    

        public virtual void glBindBuffer(int32 target, int32 buffer)
        {
        this.gl11.glBindBuffer(target, buffer);
        }
    

        public virtual void glBufferData(int32 target, int32 size, Buffer data, int32 usage)
        {
        this.gl11.glBufferData(target, size, data, usage);
        }
    

        public virtual void glBufferSubData(int32 target, int32 offset, int32 size, Buffer data)
        {
        this.gl11.glBufferSubData(target, offset, size, data);
        }
    

        public virtual void glClipPlanef(int32 plane, float[] equation, int32 offset)
        {
        this.gl11.glClipPlanef(plane, equation, offset);
        }
    

        public virtual void glClipPlanef(int32 plane, FloatBuffer equation)
        {
        this.gl11.glClipPlanef(plane, equation);
        }
    

        public virtual void glColor4ub(int8 red, int8 green, int8 blue, int8 alpha)
        {
        this.gl11.glColor4ub(red, green, blue, alpha);
        }
    

        public override void glColorPointer(int32 size, int32 type, int32 stride, int32 offset)
        {
        this.gl11.glColorPointer(size, type, stride, offset);
        }
    

        public virtual void glDeleteBuffers(int32 n, int32[] buffers, int32 offset)
        {
        this.gl11.glDeleteBuffers(n, buffers, offset);
        }
    

        public virtual void glDeleteBuffers(int32 n, IntBuffer buffers)
        {
        this.gl11.glDeleteBuffers(n, buffers);
        }
    

        public override void glDrawElements(int32 mode, int32 count, int32 type, int32 offset)
        {
        this.gl11.glDrawElements(mode, count, type, offset);
        }
    

        public virtual void glGenBuffers(int32 n, int32[] buffers, int32 offset)
        {
        this.gl11.glGenBuffers(n, buffers, offset);
        }
    

        public virtual void glGenBuffers(int32 n, IntBuffer buffers)
        {
        this.gl11.glGenBuffers(n, buffers);
        }
    

        public virtual void glGetBufferParameteriv(int32 target, int32 pname, int32[] params_, int32 offset)
        {
        this.gl11.glGetBufferParameteriv(target, pname, params_, offset);
        }
    

        public virtual void glGetBufferParameteriv(int32 target, int32 pname, IntBuffer params_)
        {
        this.gl11.glGetBufferParameteriv(target, pname, params_);
        }
    

        public virtual void glGetClipPlanef(int32 pname, float[] eqn, int32 offset)
        {
        this.gl11.glGetClipPlanef(pname, eqn, offset);
        }
    

        public virtual void glGetClipPlanef(int32 pname, FloatBuffer eqn)
        {
        this.gl11.glGetClipPlanef(pname, eqn);
        }
    

        public virtual void glGetFloatv(int32 pname, float[] params_, int32 offset)
        {
        this.gl11.glGetFloatv(pname, params_, offset);
        }
    

        public virtual void glGetFloatv(int32 pname, FloatBuffer params_)
        {
        this.gl11.glGetFloatv(pname, params_);
        }
    

        public virtual void glGetLightfv(int32 light, int32 pname, float[] params_, int32 offset)
        {
        this.gl11.glGetLightfv(light, pname, params_, offset);
        }
    

        public virtual void glGetLightfv(int32 light, int32 pname, FloatBuffer params_)
        {
        this.gl11.glGetLightfv(light, pname, params_);
        }
    

        public virtual void glGetMaterialfv(int32 face, int32 pname, float[] params_, int32 offset)
        {
        this.gl11.glGetMaterialfv(face, pname, params_, offset);
        }
    

        public virtual void glGetMaterialfv(int32 face, int32 pname, FloatBuffer params_)
        {
        this.gl11.glGetMaterialfv(face, pname, params_);
        }
    

        public virtual void glGetTexEnviv(int32 env, int32 pname, int32[] params_, int32 offset)
        {
        this.gl11.glGetTexEnviv(env, pname, params_, offset);
        }
    

        public virtual void glGetTexEnviv(int32 env, int32 pname, IntBuffer params_)
        {
        this.gl11.glGetTexEnviv(env, pname, params_);
        }
    

        public virtual void glGetTexParameterfv(int32 target, int32 pname, float[] params_, int32 offset)
        {
        this.gl11.glGetTexParameterfv(target, pname, params_, offset);
        }
    

        public virtual void glGetTexParameterfv(int32 target, int32 pname, FloatBuffer params_)
        {
        this.gl11.glGetTexParameterfv(target, pname, params_);
        }
    

        public virtual void glGetTexParameteriv(int32 target, int32 pname, int32[] params_, int32 offset)
        {
        this.gl11.glGetTexParameteriv(target, pname, params_, offset);
        }
    

        public virtual void glGetTexParameteriv(int32 target, int32 pname, IntBuffer params_)
        {
        this.gl11.glGetTexParameteriv(target, pname, params_);
        }
    

        public virtual bool glIsBuffer(int32 buffer)
        {
        return this.gl11.glIsBuffer(buffer);
        }
    

        public virtual bool glIsEnabled(int32 cap)
        {
        return this.gl11.glIsEnabled(cap);
        }
    

        public virtual bool glIsTexture(int32 texture)
        {
        return this.gl11.glIsTexture(texture);
        }
    

        public override void glNormalPointer(int32 type, int32 stride, int32 offset)
        {
        this.gl11.glNormalPointer(type, stride, offset);
        }
    

        public virtual void glPointParameterf(int32 pname, float param)
        {
        this.gl11.glPointParameterf(pname, param);
        }
    

        public virtual void glPointParameterfv(int32 pname, float[] params_, int32 offset)
        {
        this.gl11.glPointParameterfv(pname, params_, offset);
        }
    

        public virtual void glPointParameterfv(int32 pname, FloatBuffer params_)
        {
        this.gl11.glPointParameterfv(pname, params_);
        }
    

        public override void glTexCoordPointer(int32 size, int32 type, int32 stride, int32 offset)
        {
        this.gl11.glTexCoordPointer(size, type, stride, offset);
        }
    

        public virtual void glTexEnvi(int32 target, int32 pname, int32 param)
        {
        this.gl11.glTexEnvi(target, pname, param);
        }
    

        public virtual void glTexEnviv(int32 target, int32 pname, int32[] params_, int32 offset)
        {
        this.gl11.glTexEnviv(target, pname, params_, offset);
        }
    

        public virtual void glTexEnviv(int32 target, int32 pname, IntBuffer params_)
        {
        this.gl11.glTexEnviv(target, pname, params_);
        }
    

        public virtual void glTexParameterfv(int32 target, int32 pname, float[] params_, int32 offset)
        {
        this.gl11.glTexParameterfv(target, pname, params_, offset);
        }
    

        public virtual void glTexParameterfv(int32 target, int32 pname, FloatBuffer params_)
        {
        this.gl11.glTexParameterfv(target, pname, params_);
        }
    

        public override void glTexParameteri(int32 target, int32 pname, int32 param)
        {
        this.gl11.glTexParameteri(target, pname, param);
        }
    

        public virtual void glTexParameteriv(int32 target, int32 pname, int32[] params_, int32 offset)
        {
        this.gl11.glTexParameteriv(target, pname, params_, offset);
        }
    

        public virtual void glTexParameteriv(int32 target, int32 pname, IntBuffer params_)
        {
        this.gl11.glTexParameteriv(target, pname, params_);
        }
    

        public virtual void glTexParameterxv(int32 target, int32 pname, int32[] params_, int32 offset)
        {
        this.gl11.glTexParameteriv(target, pname, params_, offset);
        }
    

        public override void glVertexPointer(int32 size, int32 type, int32 stride, int32 offset)
        {
        this.gl11.glVertexPointer(size, type, stride, offset);
        }
    }
}

