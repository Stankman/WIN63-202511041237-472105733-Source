package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class NewVariablePickerHelper
   {
      
      private static var MAX_HISTORY:int = 20;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_8298:_SafeCls_58;
      
      private var _SafeStr_8868:_SafeCls_58;
      
      private var _SafeStr_8079:_SafeCls_58;
      
      public function NewVariablePickerHelper(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         _SafeStr_8079 = new _SafeCls_58();
         _SafeStr_8868 = new _SafeCls_58();
         _SafeStr_8298 = new _SafeCls_58();
      }
      
      public function addToHistory(param1:WiredVariable) : void
      {
         var _loc3_:int = param1.variableTarget;
         var _loc5_:String = param1.variableId;
         var _loc6_:int = _roomEvents.roomId;
         if(_loc6_ == 0)
         {
            return;
         }
         if(!_SafeStr_8298.hasKey(_loc6_))
         {
            _SafeStr_8298.add(_loc6_,new _SafeCls_58());
         }
         var _loc2_:_SafeCls_58 = _SafeStr_8298.getValue(_loc6_);
         if(!_loc2_.hasKey(_loc3_))
         {
            _loc2_.add(_loc3_,new Vector.<String>());
         }
         var _loc4_:Vector.<String> = _loc2_.getValue(_loc3_);
         var _loc7_:int = int(_loc4_.indexOf(_loc5_));
         if(_loc7_ >= 0)
         {
            _loc4_.removeAt(_loc7_);
         }
         _loc4_.splice(0,0,_loc5_);
         if(_loc4_.length > MAX_HISTORY)
         {
            _loc4_.pop();
         }
      }
      
      public function getHistory(param1:int) : Vector.<String>
      {
         var _loc3_:int = _roomEvents.roomId;
         if(_loc3_ == 0)
         {
            return Vector.<String>([]);
         }
         if(!_SafeStr_8298.hasKey(_loc3_))
         {
            return Vector.<String>([]);
         }
         var _loc2_:_SafeCls_58 = _SafeStr_8298.getValue(_loc3_);
         if(!_loc2_.hasKey(param1))
         {
            return Vector.<String>([]);
         }
         return _loc2_.getValue(param1);
      }
      
      public function acquireNodeView(param1:WiredStyle) : IRegionWindow
      {
         var _loc4_:_SafeCls_5959 = null;
         if(_SafeStr_8079.hasKey(param1))
         {
            var _loc3_:Vector.<IRegionWindow> = _SafeStr_8079.getValue(param1);
            if(undefined.length > 0)
            {
               return undefined.pop();
            }
         }
         if(!_SafeStr_8868.hasKey(param1))
         {
            _loc4_ = _roomEvents.wiredCtrl.presetManager.createLayout("search_tree_dropdown");
            _SafeStr_8868.add(param1,_loc4_.findChildByName("node_template"));
         }
         var _loc2_:IRegionWindow = _SafeStr_8868.getValue(param1);
         return _loc2_.clone() as IRegionWindow;
      }
      
      public function releaseNodeView(param1:WiredStyle, param2:IRegionWindow) : void
      {
         if(!_SafeStr_8079.hasKey(param1))
         {
            _SafeStr_8079.add(param1,new Vector.<IRegionWindow>());
         }
         _SafeStr_8079.getValue(param1).push(param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_8079 = "_-vo"
 * @identifier _SafeStr_8298 = "_-Dj"
 * @identifier _SafeStr_8868 = "_-q1d"
 */
