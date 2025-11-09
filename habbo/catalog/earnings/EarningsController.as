package com.sulake.habbo.catalog.earnings
{
   import _SafePkg_357._SafeCls_732;
   import _SafePkg_357._SafeCls_747;
   import _SafePkg_357._SafeCls_356;
   import _SafePkg_1557._SafeCls_2037;
   import _SafePkg_1557._SafeCls_1871;
   import _SafePkg_1557._SafeCls_1556;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_65;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_59;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.notifications._SafeCls_4763;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class EarningsController extends _SafeCls_54 implements ILinkEventTracker, _SafeCls_5999
   {
      
      private var _communicationManager:_SafeCls_59;
      
      private var _localizationManager:_SafeCls_52;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _notifications:_SafeCls_4763;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_6543:EarningsView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_9798:Boolean = true;
      
      private var _SafeStr_7603:Boolean = false;
      
      public function EarningsController(param1:_SafeCls_65, param2:uint = 0, param3:_SafeCls_55 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_59):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_4295):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_52):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_4763):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_747(onIncomeRewardStatusMessageEvent));
         addMessageEvent(new _SafeCls_732(onIncomeRewardClaimResponseMessageEvent));
         addMessageEvent(new _SafeCls_356(onIncomeRewardNotificationMessageEvent));
         context.addLinkEventTracker(this);
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _messageEvents.push(_communicationManager.addHabboConnectionMessageEvent(param1));
      }
      
      private function onIncomeRewardStatusMessageEvent(param1:_SafeCls_747) : void
      {
         var _loc3_:_SafeCls_1871 = param1.getParser();
         if(_SafeStr_6543 && !_SafeStr_6543.disposed)
         {
            _SafeStr_6543.onIncomeRewardDataReceived(_loc3_.data);
         }
         if(_SafeStr_9798)
         {
            _SafeStr_9798 = false;
            for each(var _loc2_ in _loc3_.data)
            {
               if(_loc2_.rewardType != 0 && _loc2_.amount > 0)
               {
                  _SafeStr_7603 = true;
                  break;
               }
            }
            if(_SafeStr_7603)
            {
               _toolbar.refreshPurseAreaIndicators();
            }
         }
      }
      
      private function onIncomeRewardClaimResponseMessageEvent(param1:_SafeCls_732) : void
      {
         var _loc2_:_SafeCls_1556 = null;
         if(_SafeStr_6543 && !_SafeStr_6543.disposed)
         {
            _loc2_ = param1.getParser();
            _SafeStr_6543.onIncomeRewardClaimResponse(_loc2_.rewardCategory,_loc2_.result);
         }
      }
      
      private function onIncomeRewardNotificationMessageEvent(param1:_SafeCls_356) : void
      {
         _notifications.addItem("${notification.earning.new}","earning",null,"habboUI/open/vault");
         if(_SafeStr_6543)
         {
            _sessionDataManager.getIncomeRewardStatus();
         }
         if(!_SafeStr_6543 || _SafeStr_6543.disposed)
         {
            _SafeStr_7603 = true;
            _toolbar.refreshPurseAreaIndicators();
         }
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function openCatalogue() : void
      {
         context.createLinkEvent("catalog/open");
      }
      
      public function get linkPattern() : String
      {
         return "habboUI/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 3)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            var _loc3_:* = _loc2_[2];
            if("vault" === _loc3_)
            {
               showEarnings();
            }
         }
      }
      
      public function withdrawVaultCredits() : void
      {
         _sessionDataManager.withdrawCreditVault();
      }
      
      public function claimReward(param1:int) : void
      {
         _sessionDataManager.claimReward(param1);
      }
      
      private function showEarnings() : void
      {
         if(_SafeStr_7603)
         {
            _SafeStr_7603 = false;
            _toolbar.refreshPurseAreaIndicators();
         }
         _sessionDataManager.getIncomeRewardStatus();
         if(!_SafeStr_6543 || _SafeStr_6543.disposed)
         {
            _SafeStr_6543 = new EarningsView(this,_windowManager);
         }
      }
      
      public function get showingIndicator() : Boolean
      {
         return _SafeStr_7603;
      }
      
      public function removeView() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      override public function dispose() : void
      {
         if(_messageEvents != null && _communicationManager != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         removeView();
         _messageEvents = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_54 = "_-nm"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_59 = "_-B23"
 * @identifier _SafeCls_65 = "_-g1t"
 * @identifier _SafeCls_356 = "_-j19"
 * @identifier _SafeCls_732 = "_-6y"
 * @identifier _SafeCls_747 = "_-DQ"
 * @identifier _SafeCls_1556 = "_-c1d"
 * @identifier _SafeCls_1871 = "_-Zm"
 * @identifier _SafeCls_2037 = "_-61K"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_4763 = "_-N21"
 * @identifier _SafeCls_5999 = "_-924"
 * @identifier _SafePkg_357 = "_-22F"
 * @identifier _SafePkg_1557 = "_-525"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_7603 = "_-N2y"
 * @identifier _SafeStr_9798 = "_-it"
 */
