package com.sulake.habbo.avatar.actions
{
   public class ActiveActionData implements _SafeCls_6170
   {
      
      private var _SafeStr_2849:String = "";
      
      private var _SafeStr_2842:String = "";
      
      private var _SafeStr_8203:_SafeCls_6207;
      
      private var _startFrame:int = 0;
      
      private var _overridingAction:String;
      
      public function ActiveActionData(param1:String, param2:String = "", param3:int = 0)
      {
         super();
         _SafeStr_2849 = param1;
         _SafeStr_2842 = param2;
         _startFrame = param3;
      }
      
      public function get actionType() : String
      {
         return _SafeStr_2849;
      }
      
      public function get actionParameter() : String
      {
         return _SafeStr_2842;
      }
      
      public function get definition() : _SafeCls_6207
      {
         return _SafeStr_8203;
      }
      
      public function get id() : String
      {
         if(_SafeStr_8203 == null)
         {
            return "";
         }
         return _SafeStr_8203.id + "_" + _SafeStr_2842;
      }
      
      public function set actionParameter(param1:String) : void
      {
         _SafeStr_2842 = param1;
      }
      
      public function set definition(param1:_SafeCls_6207) : void
      {
         _SafeStr_8203 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_2849 = null;
         _SafeStr_2842 = null;
         _SafeStr_8203 = null;
      }
      
      public function get startFrame() : int
      {
         return _startFrame;
      }
      
      public function get overridingAction() : String
      {
         return _overridingAction;
      }
      
      public function set overridingAction(param1:String) : void
      {
         _overridingAction = param1;
      }
      
      public function toString() : String
      {
         return "Action: " + _SafeStr_2849 + "  param: " + _SafeStr_2842;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6170 = "_-OV"
 * @identifier _SafeCls_6207 = "_-8M"
 * @identifier _SafeStr_2842 = "_-EZ"
 * @identifier _SafeStr_2849 = "_-p1S"
 * @identifier _SafeStr_8203 = "_-s1A"
 */
