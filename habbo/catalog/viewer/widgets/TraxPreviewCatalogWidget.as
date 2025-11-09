package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.viewer._SafeCls_6006;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_4770;
   
   public class TraxPreviewCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _soundManager:_SafeCls_4770;
      
      private var _SafeStr_7370:_SafeCls_5973;
      
      private var _SafeStr_7270:int = -1;
      
      public function TraxPreviewCatalogWidget(param1:_SafeCls_5986, param2:_SafeCls_4770)
      {
         super(param1);
         _SafeStr_7370 = _window.findChildByName("listen") as _SafeCls_5973;
         _SafeCls_48.log("Trax listener found button: " + _SafeStr_7370);
         if(_SafeStr_7370 != null)
         {
            _SafeStr_7370.addEventListener("WME_CLICK",onClickPlay);
            _SafeStr_7370.disable();
         }
         _soundManager = param2;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_7370 != null)
         {
            _SafeStr_7370.removeEventListener("WME_CLICK",onClickPlay);
         }
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _soundManager.musicController.stop(3);
            _soundManager = null;
         }
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         if(page.offers.length == 0)
         {
            return false;
         }
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         return true;
      }
      
      override public function closed() : void
      {
         super.closed();
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _soundManager.musicController.stop(3);
         }
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null || param1.offer == null)
         {
            return;
         }
         var _loc2_:_SafeCls_6006 = param1.offer.product;
         if(_loc2_.extraParam.length > 0)
         {
            _SafeStr_7270 = parseInt(_loc2_.extraParam);
            var _loc3_:Boolean = true;
         }
         if(_SafeStr_7370 != null)
         {
            _SafeStr_7370.disable();
         }
      }
      
      private function onClickPlay(param1:WindowMouseEvent) : void
      {
         if(_soundManager != null && _soundManager.musicController != null)
         {
            forceNoFadeoutOnPlayingSong(0);
            forceNoFadeoutOnPlayingSong(3);
            _soundManager.musicController.playSong(_SafeStr_7270,3,15,40,0,2);
         }
      }
      
      private function forceNoFadeoutOnPlayingSong(param1:int) : void
      {
         var _loc3_:int = _soundManager.musicController.getSongIdPlayingAtPriority(param1);
         if(_loc3_ != -1)
         {
            var _loc2_:ISongInfo = _soundManager.musicController.getSongInfo(_loc3_);
            if(null.soundObject != null)
            {
               null.soundObject.fadeOutSeconds = 0;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_4770 = "_-51W"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_7270 = "_-S1U"
 * @identifier _SafeStr_7370 = "_-z8"
 */
