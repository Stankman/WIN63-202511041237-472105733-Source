package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_477._SafeCls_2103;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.friendbar.landingview.*;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   
   public class UserListWidget implements ILandingViewWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_5986;
      
      private var _popup:_SafeCls_5986;
      
      private var _startOffset:int = 150;
      
      private var _SafeStr_7823:Array = [0,10,5,0,5,10,0,10,5,10];
      
      private var _SafeStr_8644:Array = [];
      
      private var _SafeStr_9750:Array = [2,4,2,2,4,2,2,2,4,2];
      
      public function UserListWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function get container() : _SafeCls_5959
      {
         return _container;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _container = null;
         if(_popup != null)
         {
            _popup.dispose();
            _popup = null;
         }
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_5986(_landingView.getXmlWindow("user_list"));
         registerMessageListeners();
      }
      
      public function refresh() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function refreshContent() : void
      {
         if(users == null)
         {
            _container.visible = false;
            return;
         }
         _container.visible = true;
         refreshList();
         backToDefaultPopup();
      }
      
      private function refreshList() : void
      {
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_5986 = null;
         var _loc1_:_SafeCls_2103 = null;
         var _loc2_:int = _startOffset;
         _loc5_ = 0;
         while(_loc5_ < 10)
         {
            _loc6_ = getAvatarContainer(_loc5_);
            if(_loc6_ == null)
            {
               _loc6_ = createAvatarContainer(_loc5_);
               _container.addChild(_loc6_);
               _loc6_.x = _loc2_;
               _loc2_ += _loc6_.width;
            }
            _loc1_ = users[_loc5_];
            _loc6_.visible = _loc1_ != null;
            if(_loc1_)
            {
               var _loc3_:_SafeCls_6062 = _SafeCls_6062(_loc6_.findChildByName("avatar_image_widget"));
               var _loc4_:_SafeCls_6167 = _SafeCls_6167(null.widget);
               _loc4_.figure = _loc1_.figure;
            }
            _loc5_++;
         }
      }
      
      private function getAvatarContainer(param1:int) : _SafeCls_5986
      {
         return _SafeCls_5986(_container.getChildByID(param1));
      }
      
      private function createAvatarContainer(param1:int) : _SafeCls_5986
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_landingView.getXmlWindow("user_entry"));
         setupVariation(_loc3_,param1);
         _loc3_.procedure = onEntry;
         _loc3_.id = param1;
         if(_SafeStr_8644.length > param1)
         {
            _loc3_.width = _SafeStr_8644[param1];
         }
         var _loc2_:_SafeCls_5959 = _loc3_.findChildByName("extra_link_region");
         _loc2_.visible = hasExtraLink();
         _loc2_.procedure = onExtraLink;
         _loc2_.id = param1;
         return _loc3_;
      }
      
      private function setupVariation(param1:_SafeCls_5986, param2:int) : void
      {
         var _loc3_:_SafeCls_6062 = _SafeCls_6062(param1.findChildByName("avatar_image_widget"));
         var _loc4_:_SafeCls_6167 = _SafeCls_6167(_loc3_.widget);
         param1.y += _SafeStr_7823[param2] + 70;
         if(_SafeStr_7823[param2] < 0)
         {
            param1.height += -_SafeStr_7823[param2];
         }
         _loc4_.direction = _SafeStr_9750[param2];
         param1.findChildByName("extra_link_region").y = param1.findChildByName("extra_link_region").y - _SafeStr_7823[param2];
      }
      
      private function getEntry(param1:_SafeCls_5959) : _SafeCls_2103
      {
         var _loc2_:int = param1.id;
         return users[_loc2_];
      }
      
      private function onEntry(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:_SafeCls_2103 = getEntry(param2);
         if(_loc3_ == null)
         {
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            _landingView.send(new _SafeCls_450(_loc3_.userId));
         }
         else if(param1.type == "WME_OVER")
         {
            showPopup(_loc3_,param2);
         }
         else if(param1.type == "WME_OUT")
         {
            backToDefaultPopup();
         }
      }
      
      private function onExtraLink(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            var _loc3_:_SafeCls_2103 = getEntry(param2);
            return;
         }
         onEntry(param1,param2.parent);
      }
      
      private function showPopup(param1:_SafeCls_2103, param2:_SafeCls_5959) : void
      {
         if(_popup == null)
         {
            _popup = _SafeCls_5986(_landingView.getXmlWindow(getPopupXml()));
            _container.addChild(_popup);
         }
         refreshPopup(param1,_popup);
         _popup.y = Math.max(0,79 - _popup.height);
         _popup.x = param2.x + (param2.width - _popup.width) / 2;
         _popup.visible = true;
      }
      
      private function backToDefaultPopup() : void
      {
         if(users.length > 0)
         {
            showPopup(users[0],_container.getChildByID(0));
         }
         else if(_popup != null)
         {
            _popup.visible = false;
         }
      }
      
      protected function get landingView() : HabboLandingView
      {
         return _landingView;
      }
      
      protected function getText(param1:String) : String
      {
         return "${" + param1 + "}";
      }
      
      protected function registerMessageListeners() : void
      {
      }
      
      protected function get users() : Array
      {
         return null;
      }
      
      protected function refreshPopup(param1:_SafeCls_2103, param2:_SafeCls_5986) : void
      {
      }
      
      protected function getPopupXml() : String
      {
         return null;
      }
      
      protected function hasExtraLink() : Boolean
      {
         return false;
      }
      
      protected function extraLinkClicked(param1:_SafeCls_2103) : void
      {
      }
      
      protected function set avatarOffsetsY(param1:Array) : void
      {
         _SafeStr_7823 = param1;
      }
      
      protected function set avatarContainerWidths(param1:Array) : void
      {
         _SafeStr_8644 = param1;
      }
      
      public function set startOffset(param1:int) : void
      {
         _startOffset = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_2103 = "_-E2N"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_477 = "_-U1I"
 * @identifier _SafeStr_7823 = "_-K2q"
 * @identifier _SafeStr_8644 = "_-4D"
 * @identifier _SafeStr_9750 = "_-C2H"
 */
