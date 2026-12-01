// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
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

    public class HudCapital : Capital
    {
        public NumberStringHud capitalGraphic;
    

        public this(NumberStringHud moneyGraphic)
        {
        this.capitalGraphic = moneyGraphic;
        }
    

        public override void removeMoney(int32 points)
        {
        base.removeMoney(points);
        this.capitalGraphic.reduce(points);
        }
    

        public override int32 getTotalMoney()
        {
        return this.capitalGraphic.get();
        }
    

        public override void addMoney(int32 points)
        {
        base.addMoney(points);
        this.capitalGraphic.add(points);
        }
    }
}

