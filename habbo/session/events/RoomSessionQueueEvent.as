package com.sulake.habbo.session.events
{
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionQueueEvent extends RoomSessionEvent
   {
      
      public static const QUEUE_STATUS:String = "RSQE_QUEUE_STATUS";
      
      public static const _SafeStr_10544:String = "c";
      
      public static const QUEUE_TYPE_NORMAL:String = "d";
      
      public static const _SafeStr_10388:int = 2;
      
      public static const _SafeStr_10424:int = 1;
      
      private var _name:String;
      
      private var _SafeStr_2479:int;
      
      private var _SafeStr_2742:_SafeCls_58;
      
      private var _SafeStr_7283:Boolean;
      
      private var _SafeStr_10797:String;
      
      public function RoomSessionQueueEvent(param1:IRoomSession, param2:String, param3:int, param4:Boolean = false, param5:Boolean = false, param6:Boolean = false)
      {
         super("RSQE_QUEUE_STATUS",param1,param5,param6);
         _name = param2;
         _SafeStr_2479 = param3;
         _SafeStr_2742 = new _SafeCls_58();
         _SafeStr_7283 = param4;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_7283;
      }
      
      public function get queueSetName() : String
      {
         return _name;
      }
      
      public function get queueSetTarget() : int
      {
         return _SafeStr_2479;
      }
      
      public function get queueTypes() : Array
      {
         return _SafeStr_2742.getKeys();
      }
      
      public function getQueueSize(param1:String) : int
      {
         return _SafeStr_2742.getValue(param1);
      }
      
      public function addQueue(param1:String, param2:int) : void
      {
         _SafeStr_2742.add(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2479 = "_-B17"
 * @identifier _SafeStr_2742 = "_-la"
 * @identifier _SafeStr_7283 = "_-bY"
 * @identifier _SafeStr_10388 = "_-N1R"
 * @identifier _SafeStr_10424 = "_-Nx"
 * @identifier _SafeStr_10544 = "_-h1Z"
 * @identifier _SafeStr_10797 = "_-12B"
 */
