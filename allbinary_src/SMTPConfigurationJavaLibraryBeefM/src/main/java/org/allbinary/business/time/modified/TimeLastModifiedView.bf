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

    public class TimeLastModifiedView : DomNodeInterface
    {
        public TimeLastModified timeLastModified;
    

        public this(TimeLastModified timeLastModified)
        {
        this.setTimeLastModified(timeLastModified);
        }
    

        public this(Node node)
        {
        this.setTimeLastModified(new TimeLastModified(DomNodeHelper.getTextNodeValue(node)));
        }
    

        public virtual Node toXmlNode(Document document)
        {
        return ModDomHelper.createTextNode(document, EntryData.getInstance().TIMECREATED, JR.toString(this.getTimeLastModified()));
        }
    

        public virtual TimeLastModified getTimeLastModified()
        {
        return this.timeLastModified;
        }
    

        public virtual void setTimeLastModified(TimeLastModified timeLastModified)
        {
        this.timeLastModified = timeLastModified;
        }
    }
}

