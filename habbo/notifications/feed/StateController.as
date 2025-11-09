package com.sulake.habbo.notifications.feed
{
   public class StateController
   {
      
      private var _SafeStr_3535:Boolean;
      
      private var _SafeStr_8016:Boolean;
      
      private var _SafeStr_8156:int = 0;
      
      private var _SafeStr_8296:int = 1;
      
      public function StateController()
      {
         super();
      }
      
      private function isActive() : Boolean
      {
         return _SafeStr_3535 && !_SafeStr_8016;
      }
      
      public function setEnabled(param1:Boolean) : int
      {
         _SafeStr_3535 = param1;
         if(!isActive())
         {
            return requestState(0);
         }
         return setVisible();
      }
      
      public function setGameMode(param1:Boolean) : int
      {
         _SafeStr_8016 = param1;
         if(!isActive())
         {
            return requestState(0);
         }
         return setVisible();
      }
      
      public function currentState() : int
      {
         return _SafeStr_8156;
      }
      
      public function requestState(param1:int) : int
      {
         if(!isActive())
         {
            _SafeStr_8296 = param1;
            return _SafeStr_8156;
         }
         _SafeStr_8156 = param1;
         _SafeStr_8296 = param1;
         return _SafeStr_8156;
      }
      
      private function setVisible() : int
      {
         var _loc1_:int = _SafeStr_8296;
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
         }
         _SafeStr_8156 = _loc1_;
         _SafeStr_8296 = _loc1_;
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_3535 = "_-X1s"
 * @identifier _SafeStr_8016 = "_-3X"
 * @identifier _SafeStr_8156 = "_-42h"
 * @identifier _SafeStr_8296 = "_-A1I"
 */
