package com.sulake.habbo.ui.widget.poll
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   
   public class PollSession implements _SafeCls_47
   {
      
      private var _SafeStr_2485:int = -1;
      
      private var _SafeStr_8094:PollWidget;
      
      private var _SafeStr_7181:_SafeCls_6319;
      
      private var _SafeStr_7178:_SafeCls_6319;
      
      private var _endMessage:String = "";
      
      private var _disposed:Boolean = false;
      
      public function PollSession(param1:int, param2:PollWidget)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_8094 = param2;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_7181 != null)
         {
            _SafeStr_7181.dispose();
            _SafeStr_7181 = null;
         }
         if(_SafeStr_7178 != null)
         {
            _SafeStr_7178.dispose();
            _SafeStr_7178 = null;
         }
         _SafeStr_8094 = null;
         _disposed = true;
      }
      
      public function showOffer(param1:String, param2:String) : void
      {
         hideOffer();
         _SafeStr_7181 = new PollOfferDialog(_SafeStr_2485,param1,param2,_SafeStr_8094);
         _SafeStr_7181.start();
      }
      
      public function hideOffer() : void
      {
         if(_SafeStr_7181 is PollOfferDialog)
         {
            if(!_SafeStr_7181.disposed)
            {
               _SafeStr_7181.dispose();
            }
            _SafeStr_7181 = null;
         }
      }
      
      public function showContent(param1:String, param2:String, param3:Array, param4:Boolean) : void
      {
         hideOffer();
         hideContent();
         _endMessage = param2;
         _SafeStr_7178 = new PollContentDialog(_SafeStr_2485,param1,param3,_SafeStr_8094,param4);
         _SafeStr_7178.start();
      }
      
      public function hideContent() : void
      {
         if(_SafeStr_7178 is PollContentDialog)
         {
            if(!_SafeStr_7178.disposed)
            {
               _SafeStr_7178.dispose();
            }
            _SafeStr_7178 = null;
         }
      }
      
      public function showThanks() : void
      {
         _SafeStr_8094.windowManager.alert("${poll_thanks_title}",_endMessage,0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
         {
            param1.dispose();
         });
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6319 = "_-62I"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_7178 = "_-Od"
 * @identifier _SafeStr_7181 = "_-z1k"
 * @identifier _SafeStr_8094 = "_-v1W"
 */
