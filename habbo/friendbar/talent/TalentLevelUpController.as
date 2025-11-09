package com.sulake.habbo.friendbar.talent
{
   import _SafePkg_1405._SafeCls_2023;
   import _SafePkg_1405._SafeCls_2082;
   import _SafePkg_1405._SafeCls_1404;
   import _SafePkg_459._SafeCls_1225;
   import _SafePkg_523._SafeCls_522;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class TalentLevelUpController implements _SafeCls_47
   {
      
      private var _habboTalent:HabboTalent;
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_9385:String;
      
      private var _SafeStr_8269:_SafeCls_5959;
      
      private var _SafeStr_8196:_SafeCls_5959;
      
      private var _SafeStr_8187:_SafeCls_5959;
      
      public function TalentLevelUpController(param1:HabboTalent)
      {
         super();
         _habboTalent = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_8187 != null)
            {
               _SafeStr_8187.dispose();
               _SafeStr_8187 = null;
            }
            if(_SafeStr_8269 != null)
            {
               _SafeStr_8269.dispose();
               _SafeStr_8269 = null;
            }
            if(_SafeStr_8196 != null)
            {
               _SafeStr_8196.dispose();
               _SafeStr_8196 = null;
            }
            closeWindow();
            _habboTalent = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function initialize() : void
      {
         _habboTalent.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_522(onTalentLevelUp));
      }
      
      private function onTalentLevelUp(param1:_SafeCls_522) : void
      {
         var _loc2_:_SafeCls_1404 = param1.getParser();
         if(_loc2_.level == 1 && _loc2_.talentTrackName == "helper" && _habboTalent.citizenshipEnabled)
         {
            return;
         }
         showWindow(_loc2_.talentTrackName,_loc2_.level,_loc2_.rewardPerks,_loc2_.rewardProducts);
      }
      
      public function showWindow(param1:String, param2:int, param3:Vector.<_SafeCls_2082>, param4:Vector.<_SafeCls_2023>) : void
      {
         closeWindow();
         _SafeStr_9385 = param1;
         _window = _habboTalent.getXmlWindow("level_up") as _SafeCls_5986;
         _window.center();
         _window.procedure = onWindowEvent;
         IStaticBitmapWrapperWindow(_window.findChildByName("level_decoration")).assetUri = "${image.library.url}talent/" + param1 + "_levelup_" + param2 + ".png";
         _window.findChildByName("level_up_message").caption = "${talent.track." + param1 + ".levelup.message}";
         _window.findChildByName("level_title").caption = "${talent.track." + param1 + ".level." + param2 + ".title}";
         _window.findChildByName("level_description").caption = "${talent.track." + param1 + ".level." + param2 + ".description}";
         var _loc8_:IItemListWindow = IItemListWindow(_window.findChildByName("reward_list"));
         var _loc6_:_SafeCls_5959 = _loc8_.removeListItem(_loc8_.getListItemByName("plus_template"));
         _SafeStr_8269 = _loc8_.removeListItem(_loc8_.getListItemByName("reward_product_template"));
         _SafeStr_8196 = _loc8_.removeListItem(_loc8_.getListItemByName("reward_vip_template"));
         _SafeStr_8187 = _loc8_.removeListItem(_loc8_.getListItemByName("reward_perk_template"));
         var _loc7_:Boolean = false;
         for each(var _loc5_ in param3)
         {
            if(_loc7_)
            {
               _loc8_.addListItem(_loc6_.clone());
            }
            _loc8_.addListItem(createRewardPerk(_loc5_));
            _loc7_ = true;
         }
         for each(var _loc9_ in param4)
         {
            if(_loc7_)
            {
               _loc8_.addListItem(_loc6_.clone());
            }
            _loc8_.addListItem(createRewardProduct(_loc9_));
            _loc7_ = true;
         }
         if(_loc8_.numListItems < 1)
         {
            _window.findChildByName("level_rewards").visible = false;
            IItemListWindow(_window.findChildByName("level_up_layout")).arrangeListItems();
         }
      }
      
      private function createRewardPerk(param1:_SafeCls_2082) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5986 = _SafeStr_8187.clone() as _SafeCls_5986;
         _SafeCls_6241(_SafeCls_6062(_loc2_.findChildByName("perk_image")).widget).badgeId = param1.perkId;
         _loc2_.findChildByName("perk_name").caption = "${perk." + param1.perkId + ".name}";
         return _loc2_;
      }
      
      private function createRewardProduct(param1:_SafeCls_2023) : _SafeCls_5959
      {
         var _loc2_:_SafeCls_5959 = null;
         if(param1.vipDays == 0)
         {
            _loc2_ = _SafeStr_8269.clone();
            IStaticBitmapWrapperWindow(_loc2_).assetUri = "${image.library.url}talent/reward_product_" + param1.productCode.toLowerCase().replace(" ","_") + ".png";
         }
         else
         {
            _loc2_ = _SafeStr_8196.clone();
            _SafeCls_5986(_loc2_).findChildByName("vip_length").caption = _habboTalent.localizationManager.getLocalizationWithParams("catalog.vip.item.header.days","","num_days",param1.vipDays);
         }
         return _loc2_;
      }
      
      private function closeWindow() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(_window == null || Boolean(_window.disposed) || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
            case "close_button":
               closeWindow();
               break;
            case "talent_button":
               closeWindow();
               _habboTalent.tracking.trackTalentTrackOpen(_SafeStr_9385,"levelup");
               _habboTalent.send(new _SafeCls_1225(_SafeStr_9385));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_522 = "_-22K"
 * @identifier _SafeCls_1225 = "_-y13"
 * @identifier _SafeCls_1404 = "_-D2u"
 * @identifier _SafeCls_2023 = "_-52F"
 * @identifier _SafeCls_2082 = "_-52s"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_459 = "_-k2"
 * @identifier _SafePkg_523 = "_-y1x"
 * @identifier _SafePkg_1405 = "_-L12"
 * @identifier _SafeStr_8187 = "_-x1m"
 * @identifier _SafeStr_8196 = "_-Sc"
 * @identifier _SafeStr_8269 = "_-O6"
 * @identifier _SafeStr_9385 = "_-t1M"
 */
