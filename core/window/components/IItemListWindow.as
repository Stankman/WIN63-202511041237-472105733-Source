package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.utils.IIterable;
   
   public interface IItemListWindow extends _SafeCls_5959, IScrollableWindow, IIterable
   {
      
      function get spacing() : int;
      
      function set spacing(param1:int) : void;
      
      function get scaleToFitItems() : Boolean;
      
      function set scaleToFitItems(param1:Boolean) : void;
      
      function get autoArrangeItems() : Boolean;
      
      function set autoArrangeItems(param1:Boolean) : void;
      
      function get resizeOnItemUpdate() : Boolean;
      
      function set resizeOnItemUpdate(param1:Boolean) : void;
      
      function get inverseResizeOnItemUpdate() : Boolean;
      
      function set inverseResizeOnItemUpdate(param1:Boolean) : void;
      
      function get numListItems() : int;
      
      function addListItem(param1:_SafeCls_5959) : _SafeCls_5959;
      
      function addListItemAt(param1:_SafeCls_5959, param2:uint) : _SafeCls_5959;
      
      function getListItemAt(param1:uint) : _SafeCls_5959;
      
      function getListItemByID(param1:uint) : _SafeCls_5959;
      
      function getListItemByName(param1:String) : _SafeCls_5959;
      
      function getListItemByTag(param1:String) : _SafeCls_5959;
      
      function getListItemIndex(param1:_SafeCls_5959) : int;
      
      function removeListItem(param1:_SafeCls_5959) : _SafeCls_5959;
      
      function removeListItemAt(param1:int) : _SafeCls_5959;
      
      function setListItemIndex(param1:_SafeCls_5959, param2:int) : void;
      
      function swapListItems(param1:_SafeCls_5959, param2:_SafeCls_5959) : void;
      
      function groupListItemsWithID(param1:uint, param2:Array, param3:int = 0) : uint;
      
      function groupListItemsWithTag(param1:String, param2:Array, param3:int = 0) : uint;
      
      function swapListItemsAt(param1:int, param2:int) : void;
      
      function removeListItems() : void;
      
      function destroyListItems() : void;
      
      function arrangeListItems() : void;
      
      function populate(param1:Array) : void;
      
      function stopDragging() : void;
      
      function set disableAutodrag(param1:Boolean) : void;
      
      function get isPartOfGridWindow() : Boolean;
      
      function set isPartOfGridWindow(param1:Boolean) : void;
      
      function get scrollableWindow() : _SafeCls_5959;
      
      function get enableScrollByDragging() : Boolean;
      
      function set enableScrollByDragging(param1:Boolean) : void;
      
      function scrollWithWheel(param1:int) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 */
