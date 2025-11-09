package com.sulake.habbo.roomevents.wired_setup.inputsources
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6083;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   
   public class SourceTypePicker
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_2200:_SafeCls_6191;
      
      private var _SafeStr_2848:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_6848:SourceTypeOption;
      
      private var _SafeStr_8544:IRegionWindow;
      
      private var _SafeStr_8671:SourceTypeOption = null;
      
      private var _SafeStr_9031:SourceTypeOption = null;
      
      private var _disposed:Boolean = false;
      
      public function SourceTypePicker(param1:HabboUserDefinedRoomEvents, param2:IItemListWindow, param3:_SafeCls_6191)
      {
         super();
         _roomEvents = param1;
         _container = param2;
         _SafeStr_2200 = param3;
         _SafeStr_8544 = sourceOptionsList.getListItemAt(0) as IRegionWindow;
         sourceOptionsList.removeListItems();
      }
      
      public function initialize(param1:Array, param2:int) : void
      {
         if(_SafeStr_6848 != null)
         {
            _SafeStr_6848.deactivate();
            _SafeStr_6848 = null;
         }
         _SafeStr_8671 = null;
         _SafeStr_9031 = null;
         marginLeft.color = 4280427042;
         marginRight.color = 4280427042;
         var _loc3_:IItemListWindow = sourceOptionsList;
         _loc3_.removeListItems();
         for each(var _loc4_ in param1)
         {
            if(!_SafeStr_2848.hasKey(_loc4_))
            {
               var _loc5_:SourceTypeOption = new SourceTypeOption(this,_SafeStr_8544.clone() as IRegionWindow,_loc4_);
               _SafeStr_2848.add(_loc4_,null);
            }
            else
            {
               _loc5_ = _SafeStr_2848.getValue(_loc4_);
            }
            if(_SafeStr_8671 == null)
            {
               _SafeStr_8671 = null;
            }
            _SafeStr_9031 = null;
            _loc3_.addListItem(null.container);
            if(_loc4_ == param2)
            {
               _SafeStr_6848 = null;
            }
         }
         if(_SafeStr_6848 != null)
         {
            _SafeStr_6848.activate();
         }
         else if(param1.length > 0)
         {
            onClick(_SafeStr_2848.getValue(param1[0]));
         }
      }
      
      public function select(param1:int) : void
      {
         for each(var _loc2_ in _SafeStr_2848.getValues())
         {
            if(param1 == _loc2_.option)
            {
               onClick(_loc2_);
            }
         }
      }
      
      internal function colorHasUpdated(param1:SourceTypeOption) : void
      {
         if(param1 == _SafeStr_8671)
         {
            marginLeft.color = 0xFF000000 | param1.backgroundColor();
         }
         if(param1 == _SafeStr_9031)
         {
            marginRight.color = 0xFF000000 | param1.backgroundColor();
         }
      }
      
      public function set disabled(param1:Boolean) : void
      {
         var _loc2_:Number = param1 ? 0.5 : 1;
         marginLeft.blend = _loc2_;
         marginRight.blend = _loc2_;
         for each(var _loc3_ in _SafeStr_2848)
         {
            _loc3_.disabled = param1;
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         _container.visible = param1;
      }
      
      internal function onClick(param1:SourceTypeOption) : void
      {
         if(param1 == _SafeStr_6848)
         {
            return;
         }
         if(_SafeStr_6848 != null)
         {
            _SafeStr_6848.deactivate();
            _SafeStr_6848 = null;
         }
         if(param1 != null)
         {
            _SafeStr_6848 = param1;
            _SafeStr_6848.activate();
            _SafeStr_2200.sourceType = _SafeStr_6848.option;
         }
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_8544.dispose();
         _SafeStr_8544 = null;
         for each(var _loc1_ in _SafeStr_2848.getValues())
         {
            _loc1_.dispose();
         }
         _SafeStr_2848.dispose();
         _SafeStr_2848 = null;
      }
      
      private function get marginLeft() : _SafeCls_6083
      {
         return _SafeCls_6083(_container.findChildByName("margin_item_color_left"));
      }
      
      private function get marginRight() : _SafeCls_6083
      {
         return _SafeCls_6083(_container.findChildByName("margin_item_color_right"));
      }
      
      private function get sourceOptionsList() : IItemListWindow
      {
         return IItemListWindow(_container.findChildByName("source_options_list"));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6083 = "_-Y1Z"
 * @identifier _SafeCls_6191 = "_-vK"
 * @identifier _SafeStr_2200 = "_-E2O"
 * @identifier _SafeStr_2848 = "_-AP"
 * @identifier _SafeStr_6848 = "_-U1N"
 * @identifier _SafeStr_8544 = "_-y8"
 * @identifier _SafeStr_8671 = "_-Z1b"
 * @identifier _SafeStr_9031 = "_-O1w"
 */
