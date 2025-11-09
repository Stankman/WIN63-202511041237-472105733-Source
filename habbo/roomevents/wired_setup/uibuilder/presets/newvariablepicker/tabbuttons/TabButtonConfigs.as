package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons
{
   import _SafePkg_2064.WiredVariable;
   import _SafePkg_2064._SafeCls_6443;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNode;
   
   public class TabButtonConfigs
   {
      
      public static var ALL_TAB_ID:int = 0;
      
      public static var RECENT_TAB_ID:int = 1;
      
      public static var USER_CREATED_TAB_ID:int = 2;
      
      public static var _SafeStr_10123:int = 3;
      
      public static var INTERNAL_TAB_ID:int = 4;
      
      public static var _SafeStr_9491:int = 5;
      
      private var _SafeStr_7278:NewVariablePicker;
      
      private var _SafeStr_8154:Vector.<TabButtonConfig>;
      
      public function TabButtonConfigs(param1:NewVariablePicker)
      {
         super();
         _SafeStr_7278 = param1;
         _SafeStr_8154 = Vector.<TabButtonConfig>([new TabButtonConfig(ALL_TAB_ID,"var_picker_all","wiredfurni.variable_picker.tab.all",allFilter),new TabButtonConfig(RECENT_TAB_ID,"var_picker_recent","wiredfurni.variable_picker.tab.recent",recentFilter),new TabButtonConfig(USER_CREATED_TAB_ID,"var_picker_usermade","wiredfurni.variable_picker.tab.user_created",userCreatedFilter),new TabButtonConfig(_SafeStr_10123,"var_picker_smart","wiredfurni.variable_picker.tab.dynamic",dynamicFilter),new TabButtonConfig(INTERNAL_TAB_ID,"var_picker_internal","wiredfurni.variable_picker.tab.internal",internalFilter),new TabButtonConfig(_SafeStr_9491,"var_picker_search","wiredfurni.variable_picker.tab.search",searchFilter)]);
      }
      
      public function get tabButtons() : Vector.<TabButtonConfig>
      {
         return _SafeStr_8154;
      }
      
      private function nodesFromVector(param1:Vector.<WiredVariable>, param2:Boolean = false) : VariableNode
      {
         var _loc11_:Array = null;
         var _loc9_:* = null;
         var _loc10_:int = 0;
         var _loc5_:String = null;
         var _loc4_:* = false;
         var _loc6_:VariableNode = null;
         var _loc7_:VariableNode = new VariableNode(null,null);
         for each(var _loc8_ in param1)
         {
            _loc11_ = Util.splitName(_loc8_);
            _loc9_ = _loc7_;
            _loc10_ = 0;
            while(_loc10_ < _loc11_.length)
            {
               _loc5_ = _loc11_[_loc10_];
               _loc4_ = _loc10_ == _loc11_.length - 1;
               _loc6_ = _loc9_.getChildNodeByName(_loc5_);
               if(_loc6_ == null)
               {
                  _loc6_ = new VariableNode(_loc4_ ? _loc8_ : null,_loc5_);
                  _loc9_.addChildNode(_loc6_);
               }
               _loc9_ = _loc6_;
               _loc10_ += 1;
            }
         }
         if(param2)
         {
            for each(var _loc3_ in _loc7_.children)
            {
               _loc3_.flatten(true);
            }
         }
         return _loc7_;
      }
      
      private function allFilter() : VariableNode
      {
         return nodesFromVector(_SafeStr_7278.filteredVariables);
      }
      
      private function recentFilter() : VariableNode
      {
         var _loc3_:WiredVariable = null;
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         var _loc2_:Vector.<String> = _SafeStr_7278.roomEvents.variablePickerHelper.getHistory(_SafeStr_7278.variableTarget);
         for each(var _loc4_ in _loc2_)
         {
            _loc3_ = _SafeStr_7278.filteredVariableById(_loc4_);
            if(_loc3_ != null)
            {
               _loc1_.push(_loc3_);
            }
         }
         return nodesFromVector(_loc1_,true);
      }
      
      private function userCreatedFilter() : VariableNode
      {
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _SafeStr_7278.filteredVariables)
         {
            if(_loc2_.variableType == _SafeCls_6443._SafeStr_10129 || _loc2_.variableType == _SafeCls_6443._SafeStr_10118)
            {
               _loc1_.push(_loc2_);
            }
         }
         return nodesFromVector(_loc1_);
      }
      
      private function dynamicFilter() : VariableNode
      {
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _SafeStr_7278.filteredVariables)
         {
            if(_loc2_.variableType == _SafeCls_6443._SafeStr_10131)
            {
               _loc1_.push(_loc2_);
            }
         }
         return nodesFromVector(_loc1_);
      }
      
      private function internalFilter() : VariableNode
      {
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _SafeStr_7278.filteredVariables)
         {
            if(_loc2_.variableType == _SafeCls_6443.INTERNAL)
            {
               _loc1_.push(_loc2_);
            }
         }
         return nodesFromVector(_loc1_);
      }
      
      private function searchFilter() : VariableNode
      {
         var _loc5_:Boolean = false;
         var _loc3_:String = _SafeStr_7278.inputField.text;
         if(_loc3_.length == "")
         {
            return nodesFromVector(new Vector.<WiredVariable>());
         }
         var _loc2_:Array = _loc3_.split(" ");
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc4_ in _SafeStr_7278.filteredVariables)
         {
            _loc5_ = true;
            for each(var _loc6_ in _loc2_)
            {
               if(_loc4_.variableName.toLowerCase().indexOf(_loc6_.toLowerCase()) == -1)
               {
                  _loc5_ = false;
                  break;
               }
            }
            if(_loc5_)
            {
               _loc1_.push(_loc4_);
            }
         }
         return nodesFromVector(_loc1_,true);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6443 = "_-Ug"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_7278 = "_-X1U"
 * @identifier _SafeStr_8154 = "_-e1K"
 * @identifier _SafeStr_9491 = "_-Jx"
 * @identifier _SafeStr_10118 = "_-px"
 * @identifier _SafeStr_10123 = "_-K2v"
 * @identifier _SafeStr_10129 = "_-SD"
 * @identifier _SafeStr_10131 = "_-qm"
 */
