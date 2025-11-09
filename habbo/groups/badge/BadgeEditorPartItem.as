package com.sulake.habbo.groups.badge
{
   import _SafePkg_162._SafeCls_2004;
   import _SafePkg_162._SafeCls_2010;
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets.IResourceManager;
   import com.sulake.core.assets._SafeCls_6238;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.groups.HabboGroupsManager;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   
   public class BadgeEditorPartItem implements _SafeCls_47, _SafeCls_6238
   {
      
      public static var BASE_PART:int = 0;
      
      public static var LAYER_PART:int = 1;
      
      public static var IMAGE_WIDTH:Number = 39;
      
      public static var IMAGE_HEIGHT:Number = 39;
      
      public static var CELL_WIDTH:Number = 13;
      
      public static var CELL_HEIGHT:Number = 13;
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _SafeStr_6747:BadgeSelectPartCtrl;
      
      private var _SafeStr_9102:int;
      
      private var _SafeStr_2391:int;
      
      private var _SafeStr_9201:String;
      
      private var _disposed:Boolean;
      
      private var _fileName:String;
      
      private var _maskFileName:String;
      
      private var _SafeStr_2940:BitmapData;
      
      private var _SafeStr_6776:BitmapData;
      
      private var _composite:BitmapData;
      
      private var _SafeStr_7217:ColorTransform = new ColorTransform(1,1,1);
      
      private var _SafeStr_9148:Boolean = false;
      
      private var _isLoaded:Boolean = false;
      
      private var _SafeStr_9039:Boolean = false;
      
      public function BadgeEditorPartItem(param1:HabboGroupsManager, param2:BadgeSelectPartCtrl, param3:int, param4:int, param5:_SafeCls_2004 = null)
      {
         super();
         _SafeStr_9102 = param3;
         _SafeStr_2590 = param1;
         _SafeStr_6747 = param2;
         _SafeStr_2391 = param4;
         _SafeStr_9201 = _SafeStr_2590.getProperty("image.library.badgepart.url");
         _composite = new BitmapData(IMAGE_WIDTH,IMAGE_HEIGHT);
         if(param5 == null)
         {
            _isLoaded = true;
            _SafeStr_9039 = true;
            _SafeStr_2940 = _SafeStr_2590.getButtonImage("badge_part_empty");
         }
         else
         {
            _fileName = param5.fileName.replace(".gif","").replace(".png","");
            _maskFileName = param5.maskFileName.replace(".gif","").replace(".png","");
            _SafeStr_9148 = _maskFileName.length > 0;
            _composite = new BitmapData(IMAGE_WIDTH,IMAGE_HEIGHT);
            _fileName = _SafeStr_9201 + "badgepart_" + _fileName + ".png";
            _maskFileName = _SafeStr_9201 + "badgepart_" + _maskFileName + ".png";
            _SafeStr_2590.windowManager.resourceManager.retrieveAsset(_fileName,this);
            _SafeStr_2590.windowManager.resourceManager.retrieveAsset(_maskFileName,this);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get partIndex() : int
      {
         return _SafeStr_9102;
      }
      
      public function receiveAsset(param1:IAsset, param2:String) : void
      {
         var _loc3_:IResourceManager = _SafeStr_2590.windowManager.resourceManager;
         if(_loc3_.isSameAsset(_fileName,param2))
         {
            _SafeStr_2940 = param1.content as BitmapData;
         }
         if(_loc3_.isSameAsset(_maskFileName,param2))
         {
            _SafeStr_6776 = param1.content as BitmapData;
         }
         checkIsImageLoaded();
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_2940)
            {
               _SafeStr_2940.dispose();
               _SafeStr_2940 = null;
            }
            if(_SafeStr_6776)
            {
               _SafeStr_6776.dispose();
               _SafeStr_6776 = null;
            }
            if(_composite)
            {
               _composite.dispose();
               _composite = null;
            }
            _fileName = null;
            _maskFileName = null;
            _SafeStr_7217 = null;
            _SafeStr_6747 = null;
            _SafeStr_2590 = null;
            _disposed = true;
         }
      }
      
      private function checkIsImageLoaded() : void
      {
         if(_SafeStr_2940 == null)
         {
            return;
         }
         if(_SafeStr_9148 && _SafeStr_6776 == null)
         {
            return;
         }
         _isLoaded = true;
         if(_SafeStr_2391 == BASE_PART)
         {
            _SafeStr_6747.onBaseImageLoaded(this);
         }
         else
         {
            _SafeStr_6747.onLayerImageLoaded(this);
         }
      }
      
      public function getComposite(param1:BadgeLayerOptions) : BitmapData
      {
         if(!_isLoaded)
         {
            return null;
         }
         if(_SafeStr_9039)
         {
            return _SafeStr_2940;
         }
         var _loc2_:_SafeCls_2010 = _SafeStr_2590.guildEditorData.badgeColors[param1.colorIndex] as _SafeCls_2010;
         _SafeStr_7217.redMultiplier = _loc2_.red / 255;
         _SafeStr_7217.greenMultiplier = _loc2_.green / 255;
         _SafeStr_7217.blueMultiplier = _loc2_.blue / 255;
         var _loc3_:Point = getPosition(param1);
         _composite.dispose();
         _composite = new BitmapData(IMAGE_WIDTH,IMAGE_HEIGHT,true,0);
         _composite.copyPixels(_SafeStr_2940,_SafeStr_2940.rect,_loc3_);
         _composite.colorTransform(_composite.rect,_SafeStr_7217);
         if(_SafeStr_9148)
         {
            _composite.copyPixels(_SafeStr_6776,_SafeStr_6776.rect,_loc3_,null,null,true);
         }
         return _composite;
      }
      
      private function getPosition(param1:BadgeLayerOptions) : Point
      {
         var _loc2_:Number = CELL_WIDTH * param1.gridX + CELL_WIDTH / 2 - _SafeStr_2940.width / 2;
         var _loc3_:Number = CELL_HEIGHT * param1.gridY + CELL_HEIGHT / 2 - _SafeStr_2940.height / 2;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ + _SafeStr_2940.width > IMAGE_WIDTH)
         {
            _loc2_ = IMAGE_WIDTH - _SafeStr_2940.width;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         if(_loc3_ + _SafeStr_2940.height > IMAGE_HEIGHT)
         {
            _loc3_ = IMAGE_HEIGHT - _SafeStr_2940.height;
         }
         return new Point(Math.floor(_loc2_),Math.floor(_loc3_));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_2004 = "_-I24"
 * @identifier _SafeCls_2010 = "_-T1A"
 * @identifier _SafeCls_6238 = "_-aY"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_2940 = "_-41T"
 * @identifier _SafeStr_6747 = "_-G1r"
 * @identifier _SafeStr_6776 = "_-O1L"
 * @identifier _SafeStr_7217 = "_-l13"
 * @identifier _SafeStr_9039 = "_-Q19"
 * @identifier _SafeStr_9102 = "_-U1Y"
 * @identifier _SafeStr_9148 = "_-wW"
 * @identifier _SafeStr_9201 = "_-Fp"
 */
