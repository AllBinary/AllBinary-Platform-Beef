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

    public class GLUtil
    {
        public int32 BYTES_PER_FLOAT;
        public FloatBuffer NULL_FLOAT_BUFFER;
        public static GLUtil instance;

        static this()
        {
            GLUtil.instance = new GLUtil();
        }

        public this()
        {
            this.jfields_GLUtil();
        }

        public void jfields_GLUtil()
        {
            this.BYTES_PER_FLOAT = 4;
            this.NULL_FLOAT_BUFFER = ByteBuffer.allocateDirect(0).asFloatBuffer();
        }
    

        public static GLUtil getInstance()
        {
        return GLUtil.instance;
        }
    

        public virtual FloatBuffer makeFloatBuffer3(float p_a, float p_b, float p_c)
        {
        ByteBuffer b = ByteBuffer.allocateDirect(3 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        FloatBuffer buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        this.position(buffer, 0);
        return buffer;
        }
    

        public virtual FloatBuffer makeFloatBuffer4(float p_a, float p_b, float p_c, float p_d)
        {
        ByteBuffer b = ByteBuffer.allocateDirect(4 * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        FloatBuffer buffer = b.asFloatBuffer();
        buffer.put(p_a);
        buffer.put(p_b);
        buffer.put(p_c);
        buffer.put(p_d);
        this.position(buffer, 0);
        return buffer;
        }
    

        public virtual FloatBuffer makeFloatBuffer(ByteBuffer byteBuffer)
        {
        ByteBuffer b = ByteBuffer.allocateDirect(byteBuffer.limit() * this.BYTES_PER_FLOAT);
        b.order(ByteOrder.nativeOrder());
        FloatBuffer buffer = b.asFloatBuffer();
        int32 unsigned = 0;
        float v = 0.0f;
        while (byteBuffer.hasRemaining())
        {
            unsigned = (((int32)(byteBuffer.get()))) & 0xFF;
            v = (((float)(unsigned))) / 255.0f;
            buffer.put(v);
        }
        this.position(buffer, 0);
        return buffer;
        }
    

        public virtual Buffer position(Buffer buffer, int32 newPosition)
        {
        return buffer.position(newPosition);
        }
    

        public virtual void rotateUVs(float[] uvs, float angleDegrees, float pivotU, float pivotV)
        {
        double angleRad = JMath.toRadians(((double)(angleDegrees)));
        double cosA = JMath.cos(angleRad);
        double sinA = JMath.sin(angleRad);
        for (int32 i = 0; i < ((int32)uvs.Count); i += 2)
        {
            float u = uvs[i];
            float v = uvs[i + 1];
            float du = u - pivotU;
            float dv = v - pivotV;
            float ru = (((float)(((du * cosA) - (dv * sinA))))) + pivotU;
            float rv = (((float)(((du * sinA) + (dv * cosA))))) + pivotV;
            uvs[i] = ru;
            uvs[i + 1] = rv;
        }
        }
    }
}

