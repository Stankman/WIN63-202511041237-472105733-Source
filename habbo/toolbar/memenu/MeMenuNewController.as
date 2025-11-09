package com.sulake.habbo.toolbar.memenu
{
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_459._SafeCls_1225;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.habbo.navigator._SafeCls_4296;
   import com.sulake.habbo.toolbar.BottomBarLeft;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.toolbar.abstractsubmenu.AbstractSubMenuController;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class MeMenuNewController extends AbstractSubMenuController
   {
      
      public static const USE_GUIDE_TOOL:String = "USE_GUIDE_TOOL";
      
      private var _SafeStr_8954:MeMenuNewIconLoader;
      
      private var _SafeStr_6904:MeMenuSettingsMenuView;
      
      public function MeMenuNewController(param1:HabboToolbar, param2:BottomBarLeft)
      {
         super(param1,param2,"me_menu_new_view_xml","HTIE_ICON_MEMENU");
         if(!param1.getBoolean("guides.enabled"))
         {
            setGuideToolVisibility(false);
         }
         if(!param1.getBoolean("classic.collectibles.hub.enabled") || !param1.getBoolean("collectibles.hub.enabled"))
         {
            setCollectiblesVisibility(false);
         }
         setMinimailVisibility(false);
         _SafeStr_8954 = new MeMenuNewIconLoader(param1);
      }
      
      override protected function onSubMenuItemClick(param1:String) : void
      {
         switch(param1)
         {
            case "profile":
               toolbar.connection.send(new _SafeCls_450(toolbar.sessionDataManager.userId));
               break;
            case "minimail":
               HabboWebTools.openMinimail("#mail/inbox/");
               break;
            case "rooms":
               var _loc2_:_SafeCls_4296 = toolbar.navigator;
               break;
            case "talents":
               var _loc3_:String = toolbar.sessionDataManager.currentTalentTrack;
               toolbar.connection.send(new _SafeCls_1225(null));
               break;
            case "achievements":
               toolbar.questEngine.showAchievements();
               break;
            case "guide":
               toolbar.toggleWindowVisibility("GUIDE");
               break;
            case "clothes":
               toolbar.context.createLinkEvent("avatareditor/open");
               break;
            case "forums":
               toolbar.context.createLinkEvent("groupforum/list/my");
               break;
            case "collectibles":
               toolbar.context.createLinkEvent("collectibles/open");
               break;
            case "settings":
         }
      }
      
      override protected function onToolbarClick(param1:HabboToolbarEvent) : void
      {
         super.onToolbarClick(param1);
         if(param1.iconId != "HTIE_ICON_MEMENU")
         {
            if(_SafeStr_6904 != null)
            {
               _SafeStr_6904.dispose();
               _SafeStr_6904 = null;
            }
         }
      }
      
      private function setGuideToolVisibility(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_5959 = window.findChildByName("guide");
         _loc2_.visible = param1;
         window.height = param1 ? _loc2_.bottom + 5 : window.findChildByName("profile").bottom + 5;
      }
      
      private function setCollectiblesVisibility(param1:Boolean) : void
      {
         window.findChildByName("collectibles").visible = param1;
      }
      
      private function setMinimailVisibility(param1:Boolean) : void
      {
         window.findChildByName("minimail").visible = param1;
      }
      
      override public function toggleVisibility() : void
      {
         var _loc1_:Boolean = false;
         super.toggleVisibility();
         if(_SafeStr_6904 != null)
         {
            _SafeStr_6904.dispose();
            _SafeStr_6904 = null;
         }
         if(window.visible)
         {
            if(!toolbar.getBoolean("talent.track.enabled"))
            {
               window.findChildByName("talents").visible = false;
            }
            if(toolbar.getBoolean("guides.enabled"))
            {
               _loc1_ = toolbar.sessionDataManager.isPerkAllowed("USE_GUIDE_TOOL");
               setGuideToolVisibility(_loc1_);
            }
         }
         reposition();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6904 != null)
         {
            _SafeStr_6904.dispose();
            _SafeStr_6904 = null;
         }
         _SafeStr_8954.dispose();
         _SafeStr_8954 = null;
         super.dispose();
      }
      
      public function set unseenMinimailsCount(param1:int) : void
      {
         setUnseenItemCount("minimail",param1);
      }
      
      public function set unseenForumsCount(param1:int) : void
      {
         setUnseenItemCount("forums",param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_1225 = "_-y13"
 * @identifier _SafeCls_4296 = "_-I2g"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_459 = "_-k2"
 * @identifier _SafeStr_6904 = "_-I2T"
 * @identifier _SafeStr_8954 = "_-WB"
 */
