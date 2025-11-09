package com.sulake.habbo.roomevents.wired_menu.variables_management.overview
{
   import _SafePkg_1458.WiredUserVariablesElement;
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_304._SafeCls_435;
   import _SafePkg_2064.WiredVariable;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection.VariableValueTableObject;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableCell;
   
   public class VariableManagementOverviewTableObject implements ITableObject
   {
      
      private var _SafeStr_2452:VariableManagementOverviewController;
      
      private var _SafeStr_6806:WiredUserVariablesElement;
      
      private var _SafeStr_3109:WiredVariable;
      
      public function VariableManagementOverviewTableObject(param1:VariableManagementOverviewController, param2:WiredUserVariablesElement, param3:WiredVariable)
      {
         super();
         _SafeStr_2452 = param1;
         _SafeStr_6806 = param2;
         _SafeStr_3109 = param3;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_6806.entityType + "-" + _SafeStr_6806.entityId;
      }
      
      public function getTableCell(param1:String) : TableCell
      {
         switch(param1)
         {
            case "usertype":
               return new TableCell(TableCell._SafeStr_6606,localize("wiredfurni.params.usertype." + _SafeStr_6806.entityType));
            case "name":
               if(_SafeStr_6806.entityType == 1)
               {
                  return new TableCell(TableCell._SafeStr_8783,_SafeStr_6806.entityName,false,true,null,onClickUsername);
               }
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_6806.entityName,false,true);
               break;
            case "creation_time":
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_6806.storage.creationTimeStr,false,true);
            case "last_update_time":
               return new TableCell(TableCell._SafeStr_6606,_SafeStr_6806.storage.lastUpdateTimeStr,false,true);
            case "value":
               return VariableValueTableObject.createVariableValueCell(_SafeStr_3109,_SafeStr_6806.storage.value,_SafeStr_2452.roomEvents,false,false);
            case "manage":
               return new TableCell(TableCell._SafeStr_8783,localize("wiredmenu.variable_management.manage"),false,false,null,onClickManage);
            default:
               return null;
         }
      }
      
      private function onClickUsername() : void
      {
         _SafeStr_2452.send(new _SafeCls_450(_SafeStr_6806.entityId,true));
      }
      
      private function onClickManage() : void
      {
         _SafeStr_2452.send(new _SafeCls_435(_SafeStr_6806.entityType,_SafeStr_6806.entityId));
      }
      
      private function localize(param1:String) : String
      {
         return localization.getLocalization(param1);
      }
      
      private function get localization() : _SafeCls_52
      {
         return _SafeStr_2452.localizationManager;
      }
      
      public function get element() : WiredUserVariablesElement
      {
         return _SafeStr_6806;
      }
      
      public function get variable() : WiredVariable
      {
         return _SafeStr_3109;
      }
      
      public function isPropertyUpdated(param1:String, param2:Object) : Boolean
      {
         var _loc3_:VariableManagementOverviewTableObject = param2 as VariableManagementOverviewTableObject;
         if(param1 == "creation_time")
         {
            return _SafeStr_6806.storage.creationTime != _loc3_.element.storage.creationTime;
         }
         if(param1 == "last_update_time")
         {
            return _SafeStr_6806.storage.lastUpdateTime != _loc3_.element.storage.lastUpdateTime;
         }
         if(param1 == "value")
         {
            return _SafeStr_6806.storage.value != _loc3_.element.storage.value || _SafeStr_3109.hasValue != _loc3_.variable.hasValue;
         }
         return false;
      }
      
      public function isUpdated(param1:Object) : Boolean
      {
         return isPropertyUpdated("creation_time",param1) || isPropertyUpdated("last_update_time",param1) || isPropertyUpdated("value",param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_435 = "_-716"
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_304 = "_-A2k"
 * @identifier _SafePkg_1458 = "_-31P"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_3109 = "_-K18"
 * @identifier _SafeStr_6606 = "_-B1H"
 * @identifier _SafeStr_6806 = "_-qs"
 * @identifier _SafeStr_8783 = "_-K2e"
 */
