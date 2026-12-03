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

    public class GraphicItemFactory
    {
        public HashMap graphicItems;
        public GraphicsItemInterfaceFactoryInterface DEFAULT;
        public static GraphicItemFactory instance;

        static this()
        {
            GraphicItemFactory.instance = new GraphicItemFactory();
        }

        public void jfields_GraphicItemFactory()
        {
            this.DEFAULT = new SelectionToolFactory();
        }
    

        public static GraphicItemFactory getInstance()
        {
        return GraphicItemFactory.instance;
        }
    

        public this()
        {
            this.jfields_GraphicItemFactory();
        this.graphicItems = StdUtil.getInstance().createHashMap();
        this.graphicItems.put(LinesGraphicItem.getStaticName(), new LinesGraphicItemFactory());
        }
    

        public virtual GraphicsItemInterfaceFactoryInterface getInstance(String itemName)
        {
        GraphicsItemInterfaceFactoryInterface graphicsItemInterfaceFactoryInterface = ((GraphicsItemInterfaceFactoryInterface)(Object)(this.graphicItems.get(itemName)));
        if (graphicsItemInterfaceFactoryInterface == null)
        {
            graphicsItemInterfaceFactoryInterface = this.DEFAULT;
        }
        return graphicsItemInterfaceFactoryInterface;
        }
    

        public virtual HashMap getInstance(BasicArrayList graphicItemNodeList)
        {
        int32 numberOfItems = graphicItemNodeList.size();
        HashMap graphicItemHashMap = StdUtil.getInstance().createHashMap();
        if (LOGGING.contains(LOGGING.MENUEVENT))
        {
        }
        for (int32 index = 0; index < numberOfItems; index++)
        {
            GraphicItemInterface graphicItem = GraphicItemBuilder.getInstance(((Node)(Object)(graphicItemNodeList.get(index))));
            graphicItemHashMap.put(graphicItem.getTreeNode(), graphicItem);
        }
        return graphicItemHashMap;
        }
    }
}

