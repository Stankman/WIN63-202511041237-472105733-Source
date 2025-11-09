package com.sulake.habbo.toolbar.memenu
{
   import _SafePkg_164._SafeCls_723;
   import _SafePkg_199._SafeCls_467;
   import com.sulake.habbo.avatar._SafeCls_5991;
   import com.sulake.habbo.avatar._SafeCls_4502;
   import com.sulake.habbo.toolbar.HabboToolbar;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class MeMenuIconLoader implements _SafeCls_4502
   {
      
      private static const MAX_ICON_HEIGHT:int = 50;
      
      private static const HEAD_MARGIN:int = 3;
      
      private var _toolbar:HabboToolbar;
      
      private var _SafeStr_8950:String;
      
      private var _SafeStr_8712:BitmapData;
      
      private var _SafeStr_8975:BitmapData;
      
      private var _SafeStr_8088:_SafeCls_723;
      
      private var _SafeStr_8240:_SafeCls_467;
      
      public function MeMenuIconLoader(param1:HabboToolbar)
      {
         super();
         _toolbar = param1;
         _SafeStr_8088 = new _SafeCls_723(onUserObject);
         _SafeStr_8240 = new _SafeCls_467(onUserChange);
         _toolbar.communicationManager.addHabboConnectionMessageEvent(_SafeStr_8088);
         _toolbar.communicationManager.addHabboConnectionMessageEvent(_SafeStr_8240);
         setMeMenuToolbarIcon();
      }
      
      private function setMeMenuToolbarIcon(param1:String = null) : void
      {
         var _loc3_:BitmapData = null;
         var _loc5_:BitmapData = null;
         var _loc7_:String = null;
         var _loc4_:String = null;
         var _loc8_:_SafeCls_5991 = null;
         var _loc6_:* = null;
         var _loc9_:BitmapData = null;
         var _loc2_:Rectangle = null;
         if(_toolbar.avatarRenderManager != null)
         {
            _loc7_ = param1 == null ? _toolbar.sessionDataManager.figure : param1;
            if(_loc7_ != _SafeStr_8950)
            {
               _loc4_ = _toolbar.sessionDataManager.gender;
               _loc8_ = _toolbar.avatarRenderManager.createAvatarImage(_loc7_,"h",_loc4_,this);
               if(_loc8_ != null)
               {
                  _loc8_.setDirection("full",2);
                  _loc3_ = _loc8_.getCroppedImage("full");
                  _loc5_ = _loc8_.getCroppedImage("head");
                  _loc8_.dispose();
               }
               _SafeStr_8950 = _loc7_;
               if(_SafeStr_8712 != null)
               {
                  _SafeStr_8712.dispose();
               }
               _SafeStr_8712 = _loc3_;
               if(_SafeStr_8975 != null)
               {
                  _SafeStr_8975.dispose();
               }
               _SafeStr_8975 = _loc5_;
            }
            else
            {
               _loc3_ = _SafeStr_8712;
               _loc5_ = _SafeStr_8975;
            }
         }
         if(_toolbar != null)
         {
            if(_loc3_ != null && _loc5_ != null)
            {
               if(_loc3_.height > 50)
               {
                  _loc9_ = new BitmapData(_loc3_.width,50,true,0);
                  _loc2_ = _loc9_.rect.clone();
                  if(_loc5_.height > 50 - 3)
                  {
                     _loc2_.offset(0,_loc5_.height - 50 + 3);
                  }
                  _loc9_.copyPixels(_loc3_,_loc2_,new Point(0,0));
                  _loc6_ = _loc9_;
               }
               else
               {
                  _loc6_ = _loc3_.clone();
               }
            }
            _toolbar.setIconBitmap("HTIE_ICON_MEMENU",_loc6_);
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
      
      private function onUserChange(param1:_SafeCls_467) : void
      {
         if(param1.id == -1)
         {
            setMeMenuToolbarIcon(param1.figure);
         }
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
         if(_SafeStr_8240 != null)
         {
            _toolbar.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_8240);
            _SafeStr_8240 = null;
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
 * @identifier _SafeCls_467 = "_-JI"
 * @identifier _SafeCls_723 = "_-51O"
 * @identifier _SafeCls_4502 = "_-MO"
 * @identifier _SafeCls_5991 = "_-Ag"
 * @identifier _SafePkg_164 = "_-M1b"
 * @identifier _SafePkg_199 = "_-k1T"
 * @identifier _SafeStr_8088 = "_-J1N"
 * @identifier _SafeStr_8240 = "_-Q1g"
 * @identifier _SafeStr_8712 = "_-N2H"
 * @identifier _SafeStr_8950 = "_-6x"
 * @identifier _SafeStr_8975 = "_-JG"
 */
