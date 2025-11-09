package com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class ExpandableDropdown implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _dropdown:_SafeCls_6144;
      
      private var _onChangeCallback:Function;
      
      private var _advancedVisible:Boolean = false;
      
      private var _SafeStr_8085:Boolean = false;
      
      private var _SafeStr_7352:Number = 0;
      
      private var _SafeStr_2848:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
      
      private var _SafeStr_8839:String;
      
      private var _SafeStr_7280:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
      
      public function ExpandableDropdown(param1:_SafeCls_6144, param2:String, param3:Function = null)
      {
         super();
         _dropdown = param1;
         _SafeStr_8839 = param2;
         _onChangeCallback = param3;
         _dropdown.addEventListener("WE_SELECTED",onSelectAction);
         _dropdown.addEventListener("WE_COLLAPSE",onDropdownCollapse);
      }
      
      public function init(param1:Vector.<ExpandableDropdownOption>, param2:int) : void
      {
         _SafeStr_2848 = param1;
         _SafeStr_8085 = false;
         _advancedVisible = false;
         _SafeStr_7352 = 0;
         populate(param2);
      }
      
      private function populate(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:int = -1;
         _SafeStr_7280.splice(0,_SafeStr_7280.length);
         var _loc4_:Vector.<String> = new Vector.<String>();
         for each(var _loc5_ in _SafeStr_2848)
         {
            if(param1 == _loc5_.id)
            {
               _loc3_ = int(_SafeStr_7280.length);
               if(_loc5_.isAdvanced && !param2)
               {
                  _advancedVisible = true;
                  populate(param1,true);
                  return;
               }
            }
            if(!_loc5_.isAdvanced || param2)
            {
               _SafeStr_7280.push(_loc5_);
               _loc4_.push(_loc5_.displayString);
            }
         }
         if(advancedOptionsAvailable && !param2)
         {
            _loc4_.push(_SafeStr_8839);
         }
         _SafeStr_8085 = true;
         _dropdown.populateWithVector(_loc4_);
         if(_loc3_ != -1)
         {
            _dropdown.selection = _loc3_;
            _SafeStr_7352 = param1;
         }
         else
         {
            _SafeStr_7352 = -1;
         }
      }
      
      private function get advancedOptionsAvailable() : Boolean
      {
         for each(var _loc1_ in _SafeStr_2848)
         {
            if(_loc1_.isAdvanced)
            {
               return true;
            }
         }
         return false;
      }
      
      private function onSelectAction(param1:_SafeCls_5966) : void
      {
         if(_dropdown.selection >= _SafeStr_7280.length)
         {
            _advancedVisible = true;
            populate(_SafeStr_7352,true);
            _dropdown.openMenu();
            return;
         }
         _SafeStr_7352 = selectedOptionId;
         if(_onChangeCallback != null)
         {
            _onChangeCallback(selectedOption);
         }
      }
      
      private function onDropdownCollapse(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_8085)
         {
            _SafeStr_8085 = false;
            return;
         }
         if(_advancedVisible && (selectedOption == null || !selectedOption.isAdvanced))
         {
            _advancedVisible = false;
            populate(selectedOptionId,false);
         }
      }
      
      public function get selectedOption() : ExpandableDropdownOption
      {
         var _loc1_:Number = _dropdown.selection;
         if(_loc1_ < 0 || _loc1_ >= _SafeStr_7280.length)
         {
            return null;
         }
         return _SafeStr_7280[_loc1_];
      }
      
      public function get selectedOptionId() : Number
      {
         return selectedOption?.id;
      }
      
      public function set selectedOptionId(param1:Number) : void
      {
         init(_SafeStr_2848,param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _dropdown.dispose();
         _dropdown = null;
         _onChangeCallback = null;
         _SafeStr_2848 = null;
         _SafeStr_8839 = null;
         _SafeStr_7280 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeStr_2848 = "_-AP"
 * @identifier _SafeStr_7280 = "_-31c"
 * @identifier _SafeStr_7352 = "_-31m"
 * @identifier _SafeStr_8085 = "_-Fd"
 * @identifier _SafeStr_8839 = "_-y1"
 */
