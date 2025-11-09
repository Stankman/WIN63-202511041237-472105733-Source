package com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class VariableValueTableObject implements ITableObject
   {
      
      private var _highlightChanges:Boolean;
      
      private var _SafeStr_3109:WiredVariable;
      
      private var _value:int;
      
      private var _SafeStr_2633:Boolean;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      public function VariableValueTableObject(param1:WiredVariable, param2:int, param3:Boolean, param4:Boolean, param5:HabboUserDefinedRoomEvents)
      {
         super();
         _SafeStr_3109 = param1;
         _value = param2;
         _SafeStr_2633 = param3;
         _highlightChanges = param4;
         _roomEvents = param5;
      }
      
      public static function createVariableValueCell(param1:WiredVariable, param2:int, param3:HabboUserDefinedRoomEvents, param4:Boolean, param5:Boolean) : TableCell
      {
         var _loc7_:Boolean = false;
         var _loc8_:String = null;
         var _loc6_:_SafeCls_52 = param3.localization;
         if(param1.hasValue)
         {
            _loc7_ = param2 == 2147483647 || param2 == -2147483648;
            if(_loc7_)
            {
               return new TableCell(TableCell._SafeStr_6606,_loc6_.getLocalization("wiredmenu.inspection.flash_restriction.text"),false,false,null,null,false,_loc6_.getLocalization("wiredmenu.inspection.flash_restriction.desc"),16734003);
            }
            _loc8_ = Util.variableValueWithString(param1,param2);
            return new TableCell(TableCell._SafeStr_6606,_loc8_,param1.canWriteValue && param5,true,String(param2),null,param4);
         }
         return new TableCell(TableCell._SafeStr_6606,"");
      }
      
      public function get identifier() : String
      {
         return _SafeStr_3109.variableId;
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:VariableValueTableObject = param2 as VariableValueTableObject;
         if(param1 == WiredMenuInspectionTab.VARIABLES_COLUMN_VARIABLE)
         {
            return _SafeStr_3109.variableName != _loc3_.variable.variableName;
         }
         if(param1 == WiredMenuInspectionTab.VARIABLES_COLUMN_VALUE)
         {
            if(_SafeStr_2633 != _loc3_.canModify)
            {
               return true;
            }
            if(_SafeStr_3109.hasValue != _loc3_.variable.hasValue)
            {
               return true;
            }
            if(!_SafeStr_3109.hasValue)
            {
               return false;
            }
            return _value != _loc3_.value || Util.getConnectedText(variable,_value) != Util.getConnectedText(_loc3_.variable,_loc3_.value);
         }
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return isPropertyUpdated(WiredMenuInspectionTab.VARIABLES_COLUMN_VALUE,param1) || isPropertyUpdated(WiredMenuInspectionTab.VARIABLES_COLUMN_VARIABLE,param1);
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         if(param1 == WiredMenuInspectionTab.VARIABLES_COLUMN_VARIABLE)
         {
            return new TableCell(TableCell._SafeStr_6606,_SafeStr_3109.variableName,false,true,_SafeStr_3109.variableName);
         }
         if(param1 == WiredMenuInspectionTab.VARIABLES_COLUMN_VALUE)
         {
            return createVariableValueCell(_SafeStr_3109,_value,_roomEvents,_highlightChanges,_SafeStr_2633);
         }
         return null;
      }
      
      private function loc(param1:String) : String
      {
         return _roomEvents.localization.getLocalization(param1);
      }
      
      public function get variable() : WiredVariable
      {
         return _SafeStr_3109;
      }
      
      public function get value() : int
      {
         return _value;
      }
      
      public function get canModify() : Boolean
      {
         return _SafeStr_2633;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_2633 = "_-X1V"
 * @identifier _SafeStr_3109 = "_-K18"
 * @identifier _SafeStr_6606 = "_-B1H"
 */
