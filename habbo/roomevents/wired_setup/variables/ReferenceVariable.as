package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_2064.SharedVariable;
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2089.SharedVariableList;
   import _SafePkg_2089._SafeCls_2125;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_1978;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.common.VariablePicker;
   import flash.utils.Dictionary;
   
   public class ReferenceVariable extends DefaultVariableType
   {
      
      private var _cont:_SafeCls_5986;
      
      private var _SafeStr_7278:VariablePicker;
      
      private var _SafeStr_8007:WiredVariable;
      
      private var _SafeStr_9001:int;
      
      private var _rooms:Vector.<Object>;
      
      private var _SafeStr_9241:Dictionary;
      
      private var _SafeStr_8927:Boolean = false;
      
      public function ReferenceVariable()
      {
         super();
      }
      
      override public function get code() : int
      {
         return _SafeCls_6481.REFERENCE_VARIABLE;
      }
      
      override public function onInit(param1:_SafeCls_5986, param2:_SafeCls_5986, param3:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1,param2,param3);
         _cont = param1;
         _SafeStr_7278 = new VariablePicker(param3,variableMenu,variableVisibilityFilter,onVariableSelected);
         _SafeStr_8007 = null;
         roomMenu.addEventListener("WE_SELECTED",onRoomSelect);
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_SafeStr_7278.selectedVariableId];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(readOnlyCheckbox.isSelected ? 1 : 0);
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_1978) : void
      {
         super.onEditStart(param1);
         _SafeStr_8927 = false;
         var _loc4_:String = param1.variableIds[0];
         var _loc3_:* = param1.intParams[0] != 0;
         Util.select(readOnlyCheckbox,_loc3_);
         initRooms(_loc4_,param1);
         var _loc2_:SharedVariableList = param1.wiredContext.referenceVariablesList;
         _SafeStr_7278.init(_loc2_ == null ? _SafeCls_2125.EMPTY : _loc2_,_loc4_,VariablePicker.UNSPECIFIED_TYPE);
         _SafeStr_8007 = _SafeStr_7278.selectedVariable;
         initialVariableName = param1.stringParam;
         _SafeStr_8927 = true;
         editable = _loc2_ != null;
      }
      
      private function set editable(param1:Boolean) : void
      {
         if(param1)
         {
            variableMenu.enable();
            roomMenu.enable();
            readOnlyCheckbox.enable();
            variableNameTxt.enable();
         }
         else
         {
            variableMenu.disable();
            roomMenu.disable();
            readOnlyCheckbox.disable();
            variableNameTxt.disable();
         }
         var _loc2_:Number = param1 ? 1 : 0.5;
         variableMenu.blend = _loc2_;
         roomMenu.blend = _loc2_;
         readOnlyCheckbox.blend = _loc2_;
      }
      
      private function initRooms(param1:String, param2:_SafeCls_1978) : void
      {
         var room:Object;
         var sharedVariable:SharedVariable;
         var roomNames:Vector.<String>;
         var i:int;
         var variableId:String = param1;
         var updated:_SafeCls_1978 = param2;
         _SafeStr_9241 = new Dictionary();
         _rooms = new Vector.<Object>();
         var selectedRoom:Object = null;
         var roomMap:Dictionary = new Dictionary();
         var selectRoomIndex:int = -1;
         var context:SharedVariableList = updated.wiredContext.referenceVariablesList;
         if(context != null)
         {
            for each(sharedVariable in context.sharedVariables)
            {
               if(!(sharedVariable.roomId in roomMap))
               {
                  room = {
                     "id":sharedVariable.roomId,
                     "name":sharedVariable.roomName
                  };
                  roomMap[sharedVariable.roomId] = room;
                  _rooms.push(room);
               }
               else
               {
                  room = roomMap[sharedVariable.roomId];
               }
               _SafeStr_9241[sharedVariable.wiredVariable] = room;
               if(sharedVariable.wiredVariable.variableId == variableId)
               {
                  selectedRoom = room;
               }
            }
            _rooms.sort(function(param1:Object, param2:Object):int
            {
               return param1.name.localeCompare(param2.name);
            });
            roomNames = new Vector.<String>();
            i = 0;
            while(i < _rooms.length)
            {
               room = _rooms[i];
               roomNames.push(room.name);
               if(room == selectedRoom)
               {
                  selectRoomIndex = i;
               }
               i += 1;
            }
            roomMenu.populateWithVector(roomNames);
            roomMenu.selection = selectRoomIndex;
         }
         _SafeStr_9001 = selectRoomIndex;
      }
      
      override public function readStringParamFromForm() : String
      {
         return variableNameTxt.text;
      }
      
      override public function get legacyInputMode() : Boolean
      {
         return true;
      }
      
      private function get variableMenu() : _SafeCls_6144
      {
         return _SafeCls_6144(_cont.findChildByName("menu_variables"));
      }
      
      private function get roomMenu() : _SafeCls_6144
      {
         return _SafeCls_6144(_cont.findChildByName("menu_room"));
      }
      
      private function get readOnlyCheckbox() : _SafeCls_6016
      {
         return _SafeCls_6016(_cont.findChildByName("read_only_checkbox"));
      }
      
      private function onRoomSelect(param1:_SafeCls_5966) : void
      {
         if(_SafeStr_9001 != roomMenu.selection && _SafeStr_8927)
         {
            _SafeStr_7278.reload(WiredVariable._SafeStr_3882);
            onVariableSelected(null);
         }
         _SafeStr_9001 = roomMenu.selection;
      }
      
      private function variableVisibilityFilter(param1:WiredVariable) : Boolean
      {
         var _loc2_:int = roomMenu.selection;
         if(_loc2_ < 0 || _loc2_ >= _rooms.length)
         {
            return false;
         }
         var _loc3_:Object = _rooms[_loc2_];
         return _SafeStr_9241[param1] == _loc3_;
      }
      
      private function onVariableSelected(param1:WiredVariable) : void
      {
         if(variableNameTxt.text.length == 0 || _SafeStr_8007 != null && _SafeStr_8007.variableName == variableNameTxt.text)
         {
            variableNameTxt.text = param1?.variableName;
         }
         _SafeStr_8007 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1978 = "_-Jo"
 * @identifier _SafeCls_2125 = "_-fl"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeCls_6481 = "_-pJ"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_3882 = "_-g1c"
 * @identifier _SafeStr_7278 = "_-X1U"
 * @identifier _SafeStr_8007 = "_-r1h"
 * @identifier _SafeStr_8927 = "_-U15"
 * @identifier _SafeStr_9001 = "_-B1i"
 * @identifier _SafeStr_9241 = "_-U1H"
 */
