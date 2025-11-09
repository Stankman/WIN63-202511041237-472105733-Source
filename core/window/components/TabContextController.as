package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils.IIterable;
   import com.sulake.core.window.utils.IIterator;
   import flash.geom.Rectangle;
   
   public class TabContextController extends WindowController implements ITabContextWindow, IIterable
   {
      
      private static const TAG_TAB_CONTEXT_SELECTOR:String = "_SELECTOR";
      
      private static const TAG_TAB_CONTEXT_CONTENT:String = "_CONTENT";
      
      protected var _SafeStr_8297:ISelectorListWindow;
      
      protected var _SafeStr_9352:_SafeCls_5986;
      
      private var _SafeStr_8911:Boolean = false;
      
      private var _SafeStr_2186:Boolean = false;
      
      public function TabContextController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         var _loc12_:Array = [];
         groupChildrenWithTag("_INTERNAL",_loc12_,-1);
         for each(var _loc13_ in _loc12_)
         {
            _loc13_.style = _style;
            _loc13_.procedure = selectorEventProc;
         }
         _SafeStr_2186 = true;
      }
      
      public function get selector() : ISelectorListWindow
      {
         if(_SafeStr_8297 == null)
         {
            _SafeStr_8297 = findChildByTag("_SELECTOR") as ISelectorListWindow;
            if(_SafeStr_8297 != null)
            {
               _SafeStr_8297.procedure = selectorEventProc;
            }
         }
         return _SafeStr_8297;
      }
      
      public function get container() : _SafeCls_5986
      {
         if(_SafeStr_9352 == null)
         {
            _SafeStr_9352 = findChildByTag("_CONTENT") as _SafeCls_5986;
         }
         return _SafeStr_9352;
      }
      
      public function get iterator() : IIterator
      {
         return _SafeStr_2186 ? selector.iterator : null;
      }
      
      public function get numTabItems() : uint
      {
         return _SafeStr_8297.numSelectables;
      }
      
      public function addTabItem(param1:ITabButtonWindow) : ITabButtonWindow
      {
         return selector.addSelectable(param1) as ITabButtonWindow;
      }
      
      public function addTabItemAt(param1:ITabButtonWindow, param2:uint) : ITabButtonWindow
      {
         return selector.addSelectableAt(param1,param2) as ITabButtonWindow;
      }
      
      public function removeTabItem(param1:ITabButtonWindow) : void
      {
         selector.removeSelectable(param1);
      }
      
      public function getTabItemAt(param1:uint) : ITabButtonWindow
      {
         return selector.getSelectableAt(param1) as ITabButtonWindow;
      }
      
      public function getTabItemByName(param1:String) : ITabButtonWindow
      {
         return selector.getSelectableByName(param1) as ITabButtonWindow;
      }
      
      public function getTabItemByID(param1:uint) : ITabButtonWindow
      {
         return selector.getSelectableByID(param1) as ITabButtonWindow;
      }
      
      public function getTabItemIndex(param1:ITabButtonWindow) : uint
      {
         return selector.getSelectableIndex(param1);
      }
      
      private function selectorEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WE_SELECTED")
         {
            notifyEventListeners(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2186 = "_-to"
 * @identifier _SafeStr_8297 = "_-p1K"
 * @identifier _SafeStr_8911 = "_-L2p"
 * @identifier _SafeStr_9352 = "_-J1O"
 */
