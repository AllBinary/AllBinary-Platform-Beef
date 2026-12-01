// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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

    public class ShapeTypeFactory
    {
        public String KEY_LINE;
        public String KEY_CIRCLE;
        public String KEY_RECTANGLE;
        public String KEY_RECT;
        public ShapeType LINE;
        public ShapeType CIRCLE;
        public ShapeType RECTANGLE;
        public static ShapeTypeFactory instance;

        static this()
        {
            ShapeTypeFactory.instance = new ShapeTypeFactory();
        }

        public void jfields_ShapeTypeFactory()
        {
            this.KEY_LINE = "line";
            this.KEY_CIRCLE = "circle";
            this.KEY_RECTANGLE = "rectangle";
            this.KEY_RECT = "rect";
        }
    

        public static ShapeTypeFactory getInstance()
        {
        return ShapeTypeFactory.instance;
        }
    

        public this()
        {
            this.jfields_ShapeTypeFactory();
        this.LINE = new ShapeType(this.KEY_LINE);
        this.CIRCLE = new ShapeType(this.KEY_CIRCLE);
        this.RECTANGLE = new ShapeType(this.KEY_RECTANGLE);
        }
    }
}

