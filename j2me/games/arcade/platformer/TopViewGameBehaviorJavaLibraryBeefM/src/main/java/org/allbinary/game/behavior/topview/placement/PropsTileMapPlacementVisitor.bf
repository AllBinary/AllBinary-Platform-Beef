// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class PropsTileMapPlacementVisitor : TileMapPlacementVisitor
    {
        public LogUtil logUtil;
        public MyRandomFactory randomFactory;

        public this()
        {
            this.jfields_PropsTileMapPlacementVisitor();
        }

        public void jfields_PropsTileMapPlacementVisitor()
        {
            this.logUtil = LogUtil.getInstance();
            this.randomFactory = MyRandomFactory.getInstance();
        }
    

        public override void visit(TiledMap lastMap, int32[][] mapData)
        {
        int32 layerIndex = 0;
        TileLayer tileLayer = (((TileLayer)(Object)(lastMap.getLayer(layerIndex))));
        int32[][] mapArray = tileLayer.getMapArray();
        int32 size = ((int32)mapData.Count);
        int32 size2 = ((int32)mapData[0].Count);
        for (int32 index = 0; index < size; index++)
        {
            for (int32 index2 = 0; index2 < size2; index2++)
            {
                if (mapArray[index][index2] == 14)
                {
                }
                else
                {
                    this.visit2(mapArray, mapData, index, index2);
                }
                if ((index % 7) == 0)
                {
                    if (mapArray[index][index2] == 19)
                    {
                        int32 randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(3);
                        if (randomInt == 0)
                        {
                            mapData[index][index2] = 1;
                        }
                        else if (randomInt == 1)
                        {
                            mapData[index][index2] = 81;
                        }
                        else if (randomInt == 2)
                        {
                            mapData[index][index2] = 97;
                        }
                    }
                    else if (mapArray[index][index2] == 17)
                    {
                        int32 randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(3);
                        if (randomInt == 0)
                        {
                            mapData[index][index2] = 17;
                        }
                        else if (randomInt == 1)
                        {
                            mapData[index][index2] = 81;
                        }
                        else if (randomInt == 2)
                        {
                            mapData[index][index2] = 97;
                        }
                    }
                }
                if ((index2 % 7) == 0)
                {
                    if (mapArray[index][index2] == 34)
                    {
                        int32 randomInt = this.randomFactory.getAbsoluteNextIntAllowZero(4);
                        if (randomInt == 0)
                        {
                            mapData[index][index2] = 33;
                        }
                        else if (randomInt == 1)
                        {
                            mapData[index][index2] = 65;
                        }
                        else if (randomInt == 2)
                        {
                            mapData[index][index2] = 81;
                        }
                        else if (randomInt == 3)
                        {
                            mapData[index][index2] = 97;
                        }
                    }
                }
            }
        }
        }
    

        public virtual void visit2(int32[][] mapArray, int32[][] mapData, int32 index, int32 index2)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        int32 countX = 0;
        int32 countY = 0;
        int32 index3 = index - 1;
        for (int32 index4 = index2 - 1; index4 > 0; index4--)
        {
            index3--;
            if ((index3 < 0) || (index4 < 0))
            {
                return;
            }
            if ((mapArray[index3][index4] != 14) || (mapData[index3][index4] != 0))
            {
                if ((countX > 10) && (countY > 10))
                {
                    for (int32 index5 = index3 + 1; index5 < (index - 1); index5++)
                    {
                        for (int32 index6 = index4 + 1; index6 < (index2 - 1); index6++)
                        {
                            if ((mapArray[index5][index6] != 14) || (mapData[index5][index6] != 0))
                            {
                                return;
                            }
                        }
                    }
                    int32 x = index - (countX / 2);
                    int32 y = index2 - (countY / 2);
                    if ((((x >= 0) && (y >= 0)) && (x < ((int32)mapData.Count))) && (y < ((int32)mapData[0].Count)))
                    {
                    }
                }
                return;
            }
            countY++;
            countX++;
        }
        }
    }
}

