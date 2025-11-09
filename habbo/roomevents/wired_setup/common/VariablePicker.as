package com.sulake.habbo.roomevents.wired_setup.common
{
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2064._SafeCls_6443;
   import _SafePkg_2089._SafeCls_2125;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import flash.utils.Dictionary;
   
   public class VariablePicker
   {
      
      public static var UNSPECIFIED_TYPE:int = 2147483647;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_7667:_SafeCls_2125;
      
      private var _dropdown:_SafeCls_6144;
      
      private var _SafeStr_3270:int;
      
      private var _SafeStr_9416:Function;
      
      private var _SafeStr_7655:Vector.<WiredVariable> = new Vector.<WiredVariable>();
      
      private var _SafeStr_8399:Function;
      
      private var _SafeStr_8030:Boolean = false;
      
      private var _SafeStr_7619:Boolean = false;
      
      private var _SafeStr_8085:Boolean = false;
      
      private var _SafeStr_7352:String = WiredVariable._SafeStr_3882;
      
      private var _SafeStr_8576:Dictionary;
      
      public function VariablePicker(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_6144, param3:Function = null, param4:Function = null)
      {
         super();
         _roomEvents = param1;
         _dropdown = param2;
         _SafeStr_9416 = param3;
         _SafeStr_8399 = param4;
         _dropdown.addEventListener("WE_SELECTED",onSelectAction);
         _dropdown.addEventListener("WE_COLLAPSE",onDropdownCollapse);
      }
      
      public function init(param1:_SafeCls_2125, param2:String, param3:int) : void
      {
         _SafeStr_7667 = param1;
         _SafeStr_3270 = param3;
         _SafeStr_8085 = false;
         _SafeStr_8030 = false;
         _SafeStr_7619 = false;
         _SafeStr_7352 = WiredVariable._SafeStr_3882;
         _SafeStr_8576 = new Dictionary();
         _SafeStr_8576[param3] = param2;
         populate(param2);
      }
      
      public function reload(param1:String) : void
      {
         init(_SafeStr_7667,param1,_SafeStr_3270);
      }
      
      private function populate(param1:String, param2:Boolean = false) : void
      {
         _SafeStr_7655.splice(0,_SafeStr_7655.length);
         var _loc7_:Vector.<String> = new Vector.<String>();
         _SafeStr_8030 = false;
         var _loc5_:int = 0;
         while(0 < _SafeStr_7667.variables.length)
         {
            var _loc4_:WiredVariable = _SafeStr_7667.variables[0];
            if((_SafeStr_9416 == null || _SafeStr_9416(null)) && null.variableName != "" && (null.variableTarget == _SafeStr_3270 || _SafeStr_3270 == UNSPECIFIED_TYPE))
            {
               if(!(null.isInvisible && param1 != null.variableId))
               {
                  if(param1 == null.variableId)
                  {
                     var _loc3_:int = int(_SafeStr_7655.length);
                     if(null.variableType == _SafeCls_6443.INTERNAL && !param2)
                     {
                        _SafeStr_7619 = true;
                        populate(param1,true);
                        return;
                     }
                  }
                  if(null.variableType == _SafeCls_6443.INTERNAL)
                  {
                     _SafeStr_8030 = true;
                  }
                  if(null.variableType != _SafeCls_6443.INTERNAL || param2)
                  {
                     _SafeStr_7655.push(null);
                     _loc7_.push(null.variableName);
                  }
               }
            }
            _loc5_++;
         }
         if(_SafeStr_8030 && !param2)
         {
            var _loc6_:String = "wiredfurni.params.variables.show_internal";
            _loc7_.push(_roomEvents.localization.getLocalization(null,null));
         }
         _SafeStr_8085 = true;
         _dropdown.populateWithVector(_loc7_);
         _SafeStr_7352 = WiredVariable._SafeStr_3882;
      }
      
      private function onSelectAction(param1:_SafeCls_5966) : void
      {
         if(_dropdown.selection >= _SafeStr_7655.length)
         {
            _SafeStr_7619 = true;
            populate(_SafeStr_7352,true);
            _dropdown.openMenu();
            return;
         }
         _SafeStr_7352 = selectedVariableId;
         if(_SafeStr_8399 != null)
         {
            _SafeStr_8399(selectedVariable);
         }
      }
      
      private function onDropdownCollapse(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_8085)
         {
            _SafeStr_8085 = false;
            return;
         }
         if(_SafeStr_7619 && (selectedVariable == null || selectedVariable.variableType != _SafeCls_6443.INTERNAL))
         {
            _SafeStr_7619 = false;
            populate(selectedVariableId,false);
         }
      }
      
      public function set variableType(param1:int) : *
      {
         if(param1 != _SafeStr_3270)
         {
            _SafeStr_8576[_SafeStr_3270] = selectedVariableId;
            _SafeStr_3270 = param1;
            var _loc2_:String = WiredVariable._SafeStr_3882;
            if(_SafeStr_3270 in _SafeStr_8576)
            {
               _loc2_ = _SafeStr_8576[_SafeStr_3270];
            }
            populate(null);
            if(_SafeStr_8399 != null)
            {
               _SafeStr_8399(selectedVariable);
            }
         }
      }
      
      public function get selectedVariable() : WiredVariable
      {
         var _loc1_:Number = _dropdown.selection;
         if(_loc1_ < 0 || _loc1_ >= _SafeStr_7655.length)
         {
            return null;
         }
         return _SafeStr_7655[_loc1_];
      }
      
      public function get selectedVariableId() : String
      {
         return selectedVariable?.variableId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2125 = "_-fl"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6443 = "_-Ug"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_3270 = "_-T1o"
 * @identifier _SafeStr_3882 = "_-g1c"
 * @identifier _SafeStr_7352 = "_-31m"
 * @identifier _SafeStr_7619 = "_-L28"
 * @identifier _SafeStr_7655 = "_-8h"
 * @identifier _SafeStr_7667 = "_-fa"
 * @identifier _SafeStr_8030 = "_-Q1E"
 * @identifier _SafeStr_8085 = "_-Fd"
 * @identifier _SafeStr_8399 = "_-02x"
 * @identifier _SafeStr_8576 = "_-m1A"
 * @identifier _SafeStr_9416 = "_-zs"
 */
