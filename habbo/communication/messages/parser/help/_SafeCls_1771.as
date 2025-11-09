package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1771 implements IMessageParser
   {
      
      private var _SafeStr_2986:int;
      
      private var _requesterName:String;
      
      private var _SafeStr_3465:String;
      
      private var _SafeStr_3704:int;
      
      private var _guideName:String;
      
      private var _SafeStr_3619:String;
      
      public function _SafeCls_1771()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_2986 = param1.readInteger();
         _requesterName = param1.readString();
         _SafeStr_3465 = param1.readString();
         _SafeStr_3704 = param1.readInteger();
         _guideName = param1.readString();
         _SafeStr_3619 = param1.readString();
         return true;
      }
      
      public function get requesterUserId() : int
      {
         return _SafeStr_2986;
      }
      
      public function get requesterName() : String
      {
         return _requesterName;
      }
      
      public function get requesterFigure() : String
      {
         return _SafeStr_3465;
      }
      
      public function get guideUserId() : int
      {
         return _SafeStr_3704;
      }
      
      public function get guideName() : String
      {
         return _guideName;
      }
      
      public function get guideFigure() : String
      {
         return _SafeStr_3619;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1771 = "_-g"
 * @identifier _SafeStr_2986 = "_-I1m"
 * @identifier _SafeStr_3465 = "_-Zx"
 * @identifier _SafeStr_3619 = "_-G2k"
 * @identifier _SafeStr_3704 = "_-I1r"
 */
