package com.sulake.habbo.toolbar.memenu
{
   import _SafePkg_283._SafeCls_282;
   import _SafePkg_164._SafeCls_723;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import com.sulake.habbo.utils.HabboFaceFocuser;
   import flash.display.BitmapData;
   
   public class MeMenuNewIconLoader implements _SafeCls_4502
   {
      
      private static const MAX_ICON_HEIGHT:int = 50;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_8950:String;
      
      private var _SafeStr_8712:BitmapData;
      
      private var _SafeStr_8088:_SafeCls_723;
      
      private var _SafeStr_8087:_SafeCls_282;
      
      public function MeMenuNewIconLoader(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
         _SafeStr_8088 = new _SafeCls_723(onUserObject);
         _SafeStr_8087 = new _SafeCls_282(onFigureUpdate);
         _toolbar.communicationManager.addHabboConnectionMessageEvent(_SafeStr_8088);
         _toolbar.communicationManager.addHabboConnectionMessageEvent(_SafeStr_8087);
         setMeMenuToolbarIcon();
      }
      
      private function setMeMenuToolbarIcon(param1:String = null) : void
      {
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc6_:_SafeCls_5991 = null;
         var _loc4_:BitmapData = null;
         if(_toolbar.avatarRenderManager != null)
         {
            _loc5_ = param1 == null ? _toolbar.sessionDataManager.figure : param1;
            if(_loc5_ != _SafeStr_8950)
            {
               _loc3_ = _toolbar.sessionDataManager.gender;
               _loc6_ = _toolbar.avatarRenderManager.createAvatarImage(_loc5_,"h",_loc3_,this);
               if(_loc6_ != null && !_loc6_.isPlaceholder())
               {
                  _loc4_ = HabboFaceFocuser.focusUserFace(_loc6_,"full",3,1);
                  _loc6_.dispose();
               }
               _SafeStr_8950 = _loc5_;
               if(_SafeStr_8712 != null)
               {
                  _SafeStr_8712.dispose();
               }
               _SafeStr_8712 = _loc4_;
            }
            else
            {
               _loc4_ = _SafeStr_8712;
            }
         }
         if(_toolbar != null)
         {
            if(_loc4_ != null)
            {
               _loc4_ = HabboFaceFocuser.cutCircleFromBitmap(_loc4_,20);
            }
            _toolbar.setIconBitmap("HTIE_ICON_MEMENU",_loc4_);
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         _SafeStr_8950 = "";
         setMeMenuToolbarIcon();
      }
      
      private function onUserObject(param1:_SafeCls_723) : void
      {
         setMeMenuToolbarIcon(param1.getParser().figure);
      }
      
      private function onFigureUpdate(param1:_SafeCls_282) : void
      {
         if(disposed)
         {
            return;
         }
         setMeMenuToolbarIcon(param1.figure);
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_8088 != null)
         {
            _toolbar.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_8088);
            _SafeStr_8088 = null;
         }
         if(_SafeStr_8087 != null)
         {
            _toolbar.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_8087);
            _SafeStr_8087 = null;
         }
         _toolbar = null;
      }
      
      public function get disposed() : Boolean
      {
         return _toolbar == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_282 = "_-k14"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_283 = "_-E2l"
 * @identifier _SafeStr_8087 = "_-H2I"
 * @identifier _SafeStr_8088 = "_-J1N"
 * @identifier _SafeStr_8712 = "_-N2H"
 * @identifier _SafeStr_8950 = "_-6x"
 */
