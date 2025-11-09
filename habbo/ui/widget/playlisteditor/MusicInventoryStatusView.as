package com.sulake.habbo.ui.widget.playlisteditor
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowMouseEvent;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class MusicInventoryStatusView
   {
      
      public static const BUY_MORE:String = "MISV_BUY_MORE";
      
      public static const PREVIEW_PLAYING:String = "MISV_PREVIEW_PLAYING";
      
      private var _container:_SafeCls_5986;
      
      private var _SafeStr_7211:_SafeCls_58 = new _SafeCls_58();
      
      private var _SafeStr_6541:PlayListEditorWidget;
      
      private var _SafeStr_6591:String;
      
      private var _SafeStr_9292:ITextWindow;
      
      private var _SafeStr_9298:ITextWindow;
      
      public function MusicInventoryStatusView(param1:PlayListEditorWidget, param2:_SafeCls_5986)
      {
         super();
         _container = param2;
         _SafeStr_6541 = param1;
         createWindows();
         hide();
      }
      
      public function destroy() : void
      {
         for each(var _loc1_ in _SafeStr_7211.getValues())
         {
            _loc1_.destroy();
         }
         _SafeStr_7211 = null;
      }
      
      public function show() : void
      {
         _container.visible = true;
      }
      
      public function hide() : void
      {
         _container.visible = false;
      }
      
      public function selectView(param1:String) : void
      {
         _container.removeChildAt(0);
         _container.addChildAt(_SafeStr_7211[param1] as _SafeCls_5986,0);
         _SafeStr_6591 = param1;
      }
      
      public function set songName(param1:String) : void
      {
         if(_SafeStr_9292 == null)
         {
            return;
         }
         _SafeStr_9292.text = param1;
      }
      
      public function set authorName(param1:String) : void
      {
         if(_SafeStr_9298 == null)
         {
            return;
         }
         _SafeStr_9298.text = param1;
      }
      
      public function setPreviewPlayingBackgroundImage(param1:BitmapData, param2:Boolean = true) : void
      {
         blitBackgroundImage("MISV_PREVIEW_PLAYING","preview_play_background_image",param1);
         if(param2 && param1 != null)
         {
            param1.dispose();
         }
      }
      
      public function setGetMoreMusicBackgroundImage(param1:BitmapData, param2:Boolean = true) : void
      {
         blitBackgroundImage("MISV_BUY_MORE","get_more_music_background_image",param1);
         if(param2 && param1 != null)
         {
            param1.dispose();
         }
      }
      
      private function createWindows() : void
      {
         var _loc3_:_SafeCls_5986 = null;
         var _loc2_:XmlAsset = null;
         _loc2_ = _SafeStr_6541.assets.getAssetByName("playlisteditor_inventory_subwindow_play_preview") as XmlAsset;
         _loc3_ = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _SafeStr_7211.add("MISV_PREVIEW_PLAYING",_loc3_);
            _SafeStr_9292 = _loc3_.getChildByName("preview_play_track_name") as ITextWindow;
            _SafeStr_9298 = _loc3_.getChildByName("preview_play_author_name") as ITextWindow;
            var _loc1_:_SafeCls_5973 = _loc3_.getChildByName("stop_preview_button") as _SafeCls_5973;
            null.addEventListener("WME_CLICK",onStopPreviewClicked);
            setPreviewPlayingBackgroundImage(_SafeStr_6541.getImageGalleryAssetBitmap("background_preview_playing"));
            assignAssetByNameToElement("jb_icon_disc",_loc3_.getChildByName("song_name_icon_bitmap") as _SafeCls_6139);
            assignAssetByNameToElement("jb_icon_composer",_loc3_.getChildByName("author_name_icon_bitmap") as _SafeCls_6139);
         }
         _loc2_ = _SafeStr_6541.assets.getAssetByName("playlisteditor_inventory_subwindow_get_more_music") as XmlAsset;
         _loc3_ = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_5986;
         if(_loc3_ != null)
         {
            _SafeStr_7211.add("MISV_BUY_MORE",_loc3_);
            var _loc4_:_SafeCls_5973 = _loc3_.getChildByName("open_catalog_button") as _SafeCls_5973;
            _loc4_.addEventListener("WME_CLICK",onOpenCatalogButtonClicked);
            setGetMoreMusicBackgroundImage(_SafeStr_6541.getImageGalleryAssetBitmap("background_get_more_music"));
         }
      }
      
      private function blitBackgroundImage(param1:String, param2:String, param3:BitmapData) : void
      {
         var _loc6_:_SafeCls_5986 = _SafeStr_7211[param1] as _SafeCls_5986;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_6139 = _loc6_.getChildByName(param2) as _SafeCls_6139;
         if(_loc4_ == null)
         {
            return;
         }
         if(param3 != null)
         {
            var _loc5_:BitmapData = new BitmapData(_loc4_.width,_loc4_.height,false,4294967295);
            _loc5_.copyPixels(param3,param3.rect,new Point(0,0));
            _loc4_.bitmap = null;
         }
      }
      
      private function assignAssetByNameToElement(param1:String, param2:_SafeCls_6139) : void
      {
         var _loc3_:BitmapData = null;
         var _loc4_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc4_ != null)
         {
            if(param2 != null && _loc4_.content != null)
            {
               _loc3_ = _loc4_.content as BitmapData;
               param2.bitmap = _loc3_.clone();
            }
         }
      }
      
      private function onOpenCatalogButtonClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.openSongDiskShopCataloguePage();
      }
      
      private function onStopPreviewClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.stopUserSong();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6591 = "_-R1m"
 * @identifier _SafeStr_7211 = "_-021"
 * @identifier _SafeStr_9292 = "_-H2"
 * @identifier _SafeStr_9298 = "_-8D"
 */
