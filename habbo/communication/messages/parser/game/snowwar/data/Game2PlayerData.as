package com.sulake.habbo.communication.messages.parser.game.snowwar.data
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   public class Game2PlayerData implements _SafeCls_47
   {
      
      private var _SafeStr_2887:int;
      
      private var _userName:String;
      
      private var _figureString:String;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_2984:int;
      
      private var _SafeStr_2472:Boolean = false;
      
      public function Game2PlayerData()
      {
         super();
      }
      
      public function dispose() : void
      {
         _userName = null;
         _figureString = null;
         _SafeStr_2472 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
         _SafeStr_2887 = param1.readInteger();
         _userName = param1.readString();
         _figureString = param1.readString();
         _SafeStr_2253 = param1.readString();
         _SafeStr_2984 = param1.readInteger();
      }
      
      public function toString() : String
      {
         return "[Game Player] " + _SafeStr_2887 + ": " + _userName;
      }
      
      public function get referenceId() : int
      {
         return _SafeStr_2887;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get figureString() : String
      {
         return _figureString;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get teamId() : int
      {
         return _SafeStr_2984;
      }
      
      public function get isDisposed() : Boolean
      {
         return _SafeStr_2472;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_2887 = "_-54"
 * @identifier _SafeStr_2984 = "_-s1U"
 */
