package com.sulake.habbo.ui.widget.poll
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetPollUpdateEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   
   public class PollWidget extends RoomWidgetBase
   {
      
      private var _SafeStr_6955:_SafeCls_58;
      
      public function PollWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super(param1,param2,param3,param4);
         _SafeStr_6955 = new _SafeCls_58();
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:PollSession = null;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6955 != null)
         {
            _loc2_ = int(_SafeStr_6955.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc1_ = _SafeStr_6955.getWithIndex(0) as PollSession;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc3_++;
            }
            _SafeStr_6955.dispose();
            _SafeStr_6955 = null;
         }
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWPUW_OFFER",showPollOffer);
         param1.addEventListener("RWPUW_ERROR",showPollError);
         param1.addEventListener("RWPUW_CONTENT",showPollContent);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWPUW_OFFER",showPollOffer);
         param1.removeEventListener("RWPUW_ERROR",showPollError);
         param1.removeEventListener("RWPUW_CONTENT",showPollContent);
      }
      
      private function showPollOffer(param1:Event) : void
      {
         var _loc4_:int = int(RoomWidgetPollUpdateEvent(param1).id);
         var _loc3_:PollSession = _SafeStr_6955.getValue(_loc4_) as PollSession;
         var _loc2_:String = RoomWidgetPollUpdateEvent(param1).summary;
         var _loc5_:String = RoomWidgetPollUpdateEvent(param1).headline;
         if(!_loc3_)
         {
            _loc3_ = new PollSession(_loc4_,this);
            _SafeStr_6955.add(_loc4_,_loc3_);
            _loc3_.showOffer(_loc5_,_loc2_);
         }
         else
         {
            _SafeCls_48.log("Poll with given id already exists!");
            _loc3_.showOffer(_loc5_,_loc2_);
         }
      }
      
      private function showPollError(param1:Event) : void
      {
         var e:Event = param1;
         windowManager.alert("${win_error}",RoomWidgetPollUpdateEvent(e).summary,0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
         {
            param1.dispose();
         });
      }
      
      private function showPollContent(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PollSession = null;
         var _loc3_:RoomWidgetPollUpdateEvent = param1 as RoomWidgetPollUpdateEvent;
         if(_loc3_ != null)
         {
            _loc4_ = _loc3_.id;
            _loc2_ = _SafeStr_6955.getValue(_loc4_) as PollSession;
            if(_loc2_ != null)
            {
               _loc2_.showContent(_loc3_.startMessage,_loc3_.endMessage,_loc3_.questionArray,_loc3_.npsPoll);
            }
         }
      }
      
      public function pollFinished(param1:int) : void
      {
         var _loc2_:PollSession = _SafeStr_6955.getValue(param1) as PollSession;
         if(_loc2_ != null)
         {
            _loc2_.showThanks();
            _loc2_.dispose();
            _SafeStr_6955.remove(param1);
         }
      }
      
      public function pollCancelled(param1:int) : void
      {
         var _loc2_:PollSession = _SafeStr_6955.getValue(param1) as PollSession;
         if(_loc2_ != null)
         {
            _loc2_.dispose();
            _SafeStr_6955.remove(param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_6955 = "_-lT"
 */
