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

    public class PreGameScrollSelectionForm : ScrollCurrentSelectionForm
    {
    

        public this(String title, ABCustomItem[] items, ItemPaintableFactory formPaintableFactory, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(title, items, formPaintableFactory, 0, 3, false, backgroundBasicColor, foregroundBasicColor)
        {
        
        }
    

        public virtual void init(Rectangle rectangle)
        {
        base.init(rectangle, FormTypeFactory.getInstance().TEMP_HORIZONTAL_FORM);
        }
    }
}

