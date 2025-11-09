package com.sulake.habbo.help
{
   import _SafePkg_2021._SafeCls_2020;
   import _SafePkg_199._SafeCls_674;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.help.guidehelp.GuideSessionController;
   import com.sulake.habbo.help.guidehelp.HelpController;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GuideHelpManager implements _SafeCls_47
   {
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_7826:HelpController;
      
      private var _SafeStr_7556:GuideSessionController;
      
      private var _SafeStr_8136:ChatReviewReporterFeedbackCtrl;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9432:Boolean;
      
      private var _SafeStr_10983:int;
      
      private var _panicRoomName:String;
      
      private var _SafeStr_7851:Timer;
      
      public function GuideHelpManager(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _SafeStr_7826 = new HelpController(this);
         _SafeStr_7556 = new GuideSessionController(this);
         _SafeStr_8136 = new ChatReviewReporterFeedbackCtrl(_habboHelp);
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_674(onRoomEnter));
      }
      
      public function get habboHelp() : HabboHelp
      {
         return _habboHelp;
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         if(_habboHelp.newUserTourEnabled && _habboHelp.newIdentity && !_SafeStr_9432 && !_habboHelp.sessionDataManager.isRealNoob)
         {
            _SafeStr_7851 = new Timer(getTourPopupDelay(),1);
            _SafeStr_7851.addEventListener("timer",onTourPopup);
            _SafeStr_7851.start();
            _habboHelp.tracking.trackEventLog("Help","","tour.new_user.create","",getTourPopupDelay());
            _habboHelp.trackGoogle("newbieTourWindow","timer_popupCreated");
         }
      }
      
      private function onTourPopup(param1:TimerEvent) : void
      {
         if(_disposed)
         {
            return;
         }
         _habboHelp.tracking.trackEventLog("Help","","tour.new_user.show","",getTourPopupDelay());
         _habboHelp.trackGoogle("newbieTourWindow","timer_popupShown");
         openTourPopup();
      }
      
      public function openTourPopup() : void
      {
         _SafeStr_7826.openTourPopup();
         _SafeStr_9432 = true;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_7826)
         {
            _SafeStr_7826.dispose();
            _SafeStr_7826 = null;
         }
         if(_SafeStr_7556)
         {
            _SafeStr_7556.dispose();
            _SafeStr_7556 = null;
         }
         if(_SafeStr_8136)
         {
            _SafeStr_8136.dispose();
            _SafeStr_8136 = null;
         }
         if(_SafeStr_7851)
         {
            _SafeStr_7851.reset();
            _SafeStr_7851 = null;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function showGuideTool() : void
      {
         _SafeStr_7556.showGuideTool();
      }
      
      public function showPendingTicket(param1:_SafeCls_2020) : void
      {
         _SafeStr_7826.showPendingTicket(param1);
      }
      
      public function createHelpRequest(param1:uint) : void
      {
         _SafeStr_7556.createHelpRequest(param1);
      }
      
      public function openReportWindow() : void
      {
         _SafeStr_7556.openReportWindow();
      }
      
      public function showFeedback(param1:String) : void
      {
         _SafeStr_8136.show(param1);
      }
      
      private function getTourPopupDelay() : int
      {
         return _habboHelp.getInteger("guide.help.new.user.tour.popup.delay",30) * 1000;
      }
      
      public function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            switch(param1.iconId)
            {
               case "HTIE_ICON_HELP":
                  _habboHelp.toggleNewHelpWindow();
                  break;
               case "HTIE_ICON_GUIDE":
                  showGuideTool();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_674 = "_-f1e"
 * @identifier _SafeCls_2020 = "_-bO"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafePkg_2021 = "_-YZ"
 * @identifier _SafeStr_7556 = "_-T1P"
 * @identifier _SafeStr_7826 = "_-uI"
 * @identifier _SafeStr_7851 = "_-PE"
 * @identifier _SafeStr_8136 = "_-81a"
 * @identifier _SafeStr_9432 = "_-q1X"
 * @identifier _SafeStr_10983 = "_-d1W"
 */
