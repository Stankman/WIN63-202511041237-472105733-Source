package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview
{
   import _SafePkg_2064.WiredVariable;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePicker;
   
   public class VariableNode
   {
      
      private var _SafeStr_3109:WiredVariable;
      
      private var _children:_SafeCls_58;
      
      private var _name:String;
      
      public function VariableNode(param1:WiredVariable, param2:String)
      {
         super();
         _SafeStr_3109 = param1;
         _name = param2;
         _children = new _SafeCls_58();
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get variable() : WiredVariable
      {
         return _SafeStr_3109;
      }
      
      public function get children() : Vector.<VariableNode>
      {
         return Vector.<VariableNode>(_children.getValues());
      }
      
      public function get childrenCount() : int
      {
         return _children.length;
      }
      
      public function getChildNodeByName(param1:String) : VariableNode
      {
         return _children.getValue(param1);
      }
      
      public function addChildNode(param1:VariableNode) : void
      {
         _children.add(param1.name,param1);
      }
      
      public function flatten(param1:Boolean = false) : Boolean
      {
         var _loc3_:VariableNode = null;
         if(_children.length == 1 && _SafeStr_3109 == null)
         {
            _loc3_ = _children.getValues()[0];
            if(_loc3_.flatten())
            {
               _SafeStr_3109 = _loc3_.variable;
               _children = new _SafeCls_58();
            }
         }
         var _loc2_:Boolean = _SafeStr_3109 != null && _children.length == 0;
         if(param1 && _loc2_)
         {
            _name = _SafeStr_3109.variableName;
         }
         return _loc2_;
      }
      
      public function canBeSelected(param1:NewVariablePicker) : Boolean
      {
         if(_SafeStr_3109 == null)
         {
            return false;
         }
         if(param1.variableFilter != null && !param1.variableFilter(variable))
         {
            return false;
         }
         return true;
      }
      
      public function isDisabled(param1:NewVariablePicker) : Boolean
      {
         if(canBeSelected(param1))
         {
            return false;
         }
         if(_children)
         {
            for each(var _loc2_ in _children)
            {
               if(!_loc2_.isDisabled(param1))
               {
                  return false;
               }
            }
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafePkg_2064 = "_-BA"
 * @identifier _SafeStr_3109 = "_-K18"
 */
