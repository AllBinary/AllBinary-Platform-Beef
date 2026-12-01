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

    public class TimeCreatedView : DomNodeInterface
    {
        public TimeCreated timeCreated;
    

        public this(TimeCreated timeCreated)
        {
        this.setTimeCreated(timeCreated);
        }
    

        public this(Node node)
        {
        this.setTimeCreated(new TimeCreated(DomNodeHelper.getTextNodeValue(node)));
        }
    

        public virtual Node toXmlNode(Document document)
        {
        return ModDomHelper.createTextNode(document, EntryData.getInstance().TIMECREATED, JR.toString(this.getTimeCreated()));
        }
    

        public virtual TimeCreated getTimeCreated()
        {
        return this.timeCreated;
        }
    

        public virtual void setTimeCreated(TimeCreated timeCreated)
        {
        this.timeCreated = timeCreated;
        }
    }
}

