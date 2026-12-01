// Generated Code Do Not Modify
namespace AllBinary
{

    public interface GL11Ext : GL
    {
        void glTexParameterfv(int32 target, int32 pname, float[] param, int32 offset);
        void glCurrentPaletteMatrixOES(int32 matrixpaletteindex);
        void glDrawTexfOES(float x, float y, float z, float width, float height);
        void glDrawTexfvOES(float[] coords, int32 offset);
        void glDrawTexfvOES(FloatBuffer coords);
        void glDrawTexiOES(int32 x, int32 y, int32 z, int32 width, int32 height);
        void glDrawTexivOES(int32[] coords, int32 offset);
        void glDrawTexivOES(IntBuffer coords);
        void glDrawTexsOES(int16 x, int16 y, int16 z, int16 width, int16 height);
        void glDrawTexsvOES(int16[] coords, int32 offset);
        void glDrawTexsvOES(ShortBuffer coords);
        void glDrawTexxOES(int32 x, int32 y, int32 z, int32 width, int32 height);
        void glDrawTexxvOES(int32[] coords, int32 offset);
        void glDrawTexxvOES(IntBuffer coords);
        void glEnable(int32 cap);
        void glEnableClientState(int32 array);
        void glLoadPaletteFromModelViewMatrixOES();
        void glMatrixIndexPointerOES(int32 size, int32 type, int32 stride, Buffer pointer);
        void glMatrixIndexPointerOES(int32 size, int32 type, int32 stride, int32 offset);
        void glWeightPointerOES(int32 size, int32 type, int32 stride, Buffer pointer);
        void glWeightPointerOES(int32 size, int32 type, int32 stride, int32 offset);

        public class JStatic
        {
        public const int32 GL_MATRIX_INDEX_ARRAY_BUFFER_BINDING_OES = 35742;
        public const int32 GL_MATRIX_INDEX_ARRAY_OES = 34884;
        public const int32 GL_MATRIX_INDEX_ARRAY_POINTER_OES = 34889;
        public const int32 GL_MATRIX_INDEX_ARRAY_SIZE_OES = 34886;
        public const int32 GL_MATRIX_INDEX_ARRAY_STRIDE_OES = 34888;
        public const int32 GL_MATRIX_INDEX_ARRAY_TYPE_OES = 34887;
        public const int32 GL_MATRIX_PALETTE_OES = 34880;
        public const int32 GL_MAX_PALETTE_MATRICES_OES = 34882;
        public const int32 GL_MAX_VERTEX_UNITS_OES = 34468;
        public const int32 GL_TEXTURE_CROP_RECT_OES = 35741;
        public const int32 GL_WEIGHT_ARRAY_BUFFER_BINDING_OES = 34974;
        public const int32 GL_WEIGHT_ARRAY_OES = 34477;
        public const int32 GL_WEIGHT_ARRAY_POINTER_OES = 34476;
        public const int32 GL_WEIGHT_ARRAY_SIZE_OES = 34475;
        public const int32 GL_WEIGHT_ARRAY_STRIDE_OES = 34474;
        public const int32 GL_WEIGHT_ARRAY_TYPE_OES = 34473;
        }
    }
}

