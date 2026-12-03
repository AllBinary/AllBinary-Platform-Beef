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

    public class SearchParams
    {
        public HashMap columnsAndSearchValues;
        public String order;
        public String sortBy;
        public String listLength;
        public String startPage;
        public String endPage;
    

        public this(HttpServletRequest request)
        {
        this.columnsAndSearchValues = StdUtil.getInstance().createHashMap();
        this.setLength(request.getParameter(SearchData.LENGTH));
        this.setOrder(request.getParameter(SearchData.ORDER));
        String page = request.getParameter(SearchData.PAGE);
        this.setStartPage(page);
        this.setEndPage(page);
        this.setSortBy(request.getParameter(SearchData.SORTBY));
        int32 index = 0;
        String columnName = request.getParameter(JR.cat(JR.str(SearchData.COLUMNNAME), "[0]"));
        String columnValue = request.getParameter(JR.cat(JR.str(SearchData.COLUMNVALUE), "[0]"));
        while (columnName != null)
        {
            this.add(columnName, columnValue);
            index++;
            columnName = request.getParameter(JR.cat(JR.cat(JR.cat(JR.str(SearchData.COLUMNNAME), "["), JR.str(index)), "]"));
            columnValue = request.getParameter(JR.cat(JR.cat(JR.cat(JR.str(SearchData.COLUMNVALUE), "["), JR.str(index)), "]"));
        }
        }
    

        public virtual void add(String column, String value)
        {
        this.columnsAndSearchValues.put(column, value);
        }
    

        public virtual void setOrder(String value)
        {
        this.order = value;
        }
    

        public virtual void setSortBy(String value)
        {
        this.sortBy = value;
        }
    

        public virtual void setLength(String value)
        {
        this.listLength = value;
        }
    

        public virtual void setStartPage(String value)
        {
        this.startPage = value;
        }
    

        public virtual void setEndPage(String value)
        {
        this.endPage = value;
        }
    

        public virtual HashMap get()
        {
        return this.columnsAndSearchValues;
        }
    

        public virtual String getOrder()
        {
        return this.order;
        }
    

        public virtual String getSortBy()
        {
        return this.sortBy;
        }
    

        public virtual String getLength()
        {
        return this.listLength;
        }
    

        public virtual Object getLengthInt()
        {
        if (this.listLength != null)
        {
            return JR.boxInteger(this.listLength);
        }
        else
        {
            return JR.boxInteger(0);
        }
        }
    

        public virtual String getStartPage()
        {
        return this.startPage;
        }
    

        public virtual String getEndPage()
        {
        return this.endPage;
        }
    

        public virtual Object getStartPageInt()
        {
        if (this.startPage != null)
        {
            return JR.boxInteger(this.startPage);
        }
        else
        {
            return JR.boxInteger(0);
        }
        }
    

        public virtual Object getEndPageInt()
        {
        if (this.endPage != null)
        {
            return JR.boxInteger(this.endPage);
        }
        else
        {
            return JR.boxInteger(0);
        }
        }
    

        public virtual Node getParamsNode(Document document)
        {
        Node paramsNode = ModDomHelper.createNameValueNodes(document, SearchData.PARAMS, SearchData.PARAMS);
        paramsNode.appendChild(this.getFieldsNode(document));
        paramsNode.appendChild(this.getOrderNode(document));
        paramsNode.appendChild(this.getSortByNode(document));
        paramsNode.appendChild(this.getLengthNode(document));
        return paramsNode;
        }
    

        public Node getFieldsNode(Document document)
        {
        Node fieldsNode = ModDomHelper.createNameValueNodes(document, SearchData.FIELDS, JR.toString(JR.boxInteger(this.columnsAndSearchValues.size())));
        Set set = this.columnsAndSearchValues.keySet();
        Object[] searchValueArray = set.toArray();
        int32 size = ((int32)searchValueArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String key = ((String)(Object)(searchValueArray[index]));
            String searchValue = ((String)(Object)(this.columnsAndSearchValues.get(key)));
            fieldsNode.appendChild(ModDomHelper.createNameValueNodes(document, SearchData.FIELD, key, ToDomHelper.convertNull(searchValue)));
        }
        return fieldsNode;
        }
    

        public Node getOrderNode(Document document)
        {
        return ModDomHelper.createNameValueNodes(document, SearchData.ORDER, ToDomHelper.convertNull(this.getOrder()));
        }
    

        public Node getSortByNode(Document document)
        {
        return ModDomHelper.createNameValueNodes(document, SearchData.SORTBY, ToDomHelper.convertNull(this.getSortBy()));
        }
    

        public Node getLengthNode(Document document)
        {
        return ModDomHelper.createNameValueNodes(document, SearchData.LENGTH, ToDomHelper.convertNull(this.getLength()));
        }
    }
}

