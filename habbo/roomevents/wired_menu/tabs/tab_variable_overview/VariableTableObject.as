package com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class VariableTableObject implements ITableObject
   {
      
      private var _SafeStr_3109:WiredVariable;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      public function VariableTableObject(param1:WiredVariable, param2:HabboUserDefinedRoomEvents)
      {
         super();
         _SafeStr_3109 = param1;
         _roomEvents = param2;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_3109.variableId;
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:WiredVariable = (param2 as VariableTableObject).variable;
         if(param1 == WiredMenuOverviewTab.LIST_COLUMN_NAME)
         {
            return _SafeStr_3109.variableName != _loc3_.variableName;
         }
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         var _loc2_:WiredVariable = (param1 as VariableTableObject).variable;
         return _SafeStr_3109.variableName != _loc2_.variableName;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         if(param1 == WiredMenuOverviewTab.LIST_COLUMN_NAME)
         {
            return new TableCell(TableCell._SafeStr_6606,variable.variableName);
         }
         return null;
      }
      
      public function get variable() : WiredVariable
      {
         return _SafeStr_3109;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_3109 = "_-K18"
 * @identifier _SafeStr_6606 = "_-B1H"
 */
