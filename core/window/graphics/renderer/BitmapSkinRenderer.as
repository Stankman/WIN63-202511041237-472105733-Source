package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.utils.profiler.tracking.TrackedBitmapData;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.graphics._SafeCls_6357;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class BitmapSkinRenderer extends SkinRenderer implements ISkinRenderer
   {
      
      protected static const _SafeStr_6574:Rectangle = new Rectangle();
      
      protected static const _SafeStr_9788:Point = new Point();
      
      protected var _bitmapCache:Dictionary;
      
      protected var _SafeStr_7007:Matrix;
      
      protected var _SafeStr_7217:ColorTransform;
      
      public function BitmapSkinRenderer(param1:String)
      {
         super(param1);
         _bitmapCache = new Dictionary(false);
         _SafeStr_7007 = new Matrix();
         _SafeStr_7217 = new ColorTransform();
      }
      
      override public function parse(param1:IAsset, param2:XMLList, param3:_SafeCls_55) : void
      {
         _SafeCls_6357.parseSkinDescription(param1.content as XML,param2,this,name,param3);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            super.dispose();
            _SafeStr_7007 = null;
            _SafeStr_7217 = null;
            for(var _loc2_ in _bitmapCache)
            {
               var _loc1_:BitmapData = _bitmapCache[null] as BitmapData;
               null.dispose();
               delete _bitmapCache[null];
            }
            _bitmapCache = null;
         }
      }
      
      override public function isStateDrawable(param1:uint) : Boolean
      {
         return _SafeStr_7108[param1] != null;
      }
      
      override public function draw(param1:_SafeCls_5959, param2:BitmapData, param3:Rectangle, param4:uint, param5:Boolean) : void
      {
         var _loc13_:* = 0;
         var _loc8_:ISkinTemplateEntity = null;
         var _loc15_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc20_:* = 0;
         var _loc22_:SkinLayoutEntity = null;
         var _loc14_:BitmapData = null;
         var _loc24_:int = 0;
         var _loc27_:* = 0;
         var _loc26_:int = 0;
         var _loc17_:BitmapData = null;
         var _loc23_:ISkinLayout = _SafeStr_7225[param4];
         var _loc6_:ISkinTemplate = _SafeStr_7108[param4];
         if(_loc23_ == null)
         {
            _loc23_ = _SafeStr_7225[0];
            _loc6_ = _SafeStr_7108[0];
         }
         _loc13_ = uint(_loc23_.numChildren);
         if(_loc23_ != null && _loc13_ > 0)
         {
            var _loc10_:int = param3.width - _loc23_.width;
            var _loc28_:int = param3.height - _loc23_.height;
            var _loc12_:Boolean = !param1.background && (param1.color & 0xFFFFFF) < 16777215;
            if(_loc12_)
            {
               _SafeStr_7217.redMultiplier = ((param1.color & 0xFF0000) >> 16) / 255;
               _SafeStr_7217.greenMultiplier = ((param1.color & 0xFF00) >> 8) / 255;
               _SafeStr_7217.blueMultiplier = (param1.color & 0xFF) / 255;
               _SafeStr_7217.alphaMultiplier = 1;
            }
            _loc20_ = 0;
            while(_loc20_ < _loc13_)
            {
               _loc22_ = _loc23_.getChildAt(_loc20_) as SkinLayoutEntity;
               _loc8_ = _loc6_.getChildByName(_loc22_.name) as ISkinTemplateEntity;
               if(_loc8_ != null)
               {
                  _loc14_ = getBitmapFromCache(_loc6_,_loc22_.name);
                  if(_loc12_ && _loc22_.colorize)
                  {
                     _loc14_ = _loc14_.clone();
                     _loc14_.colorTransform(_loc14_.rect,_SafeStr_7217);
                  }
                  _loc15_ = false;
                  _loc9_ = false;
                  _SafeStr_6574.x = _loc22_.region.x + param3.x;
                  _SafeStr_6574.y = _loc22_.region.y + param3.y;
                  _SafeStr_6574.width = _loc22_.region.width;
                  _SafeStr_6574.height = _loc22_.region.height;
                  if(_loc22_.scaleH == 1)
                  {
                     _SafeStr_6574.x += _loc10_;
                  }
                  else if(_loc22_.scaleH == 2)
                  {
                     _loc15_ = true;
                     _SafeStr_6574.right += _loc10_;
                     if(_SafeStr_6574.width < 1)
                     {
                        break;
                     }
                  }
                  else if(_loc22_.scaleH == 4)
                  {
                     _loc15_ = true;
                     _SafeStr_6574.right += _loc10_;
                     if(_SafeStr_6574.width < 1)
                     {
                        break;
                     }
                  }
                  else if(_loc22_.scaleH == 8)
                  {
                     _SafeStr_6574.x = param3.width / 2 - _SafeStr_6574.width / 2;
                  }
                  if(_loc22_.scaleV == 1)
                  {
                     _SafeStr_6574.y += _loc28_;
                  }
                  else if(_loc22_.scaleV == 2)
                  {
                     _loc9_ = true;
                     _SafeStr_6574.bottom += _loc28_;
                     if(_SafeStr_6574.height < 1)
                     {
                        break;
                     }
                  }
                  else if(_loc22_.scaleV == 4)
                  {
                     _loc9_ = true;
                     _SafeStr_6574.bottom += _loc28_;
                     if(_SafeStr_6574.height < 1)
                     {
                        break;
                     }
                  }
                  else if(_loc22_.scaleV == 8)
                  {
                     _SafeStr_6574.y = param3.height / 2 - _SafeStr_6574.height / 2;
                  }
                  if(!_loc15_ && !_loc9_)
                  {
                     param2.copyPixels(_loc14_,_loc14_.rect,_SafeStr_6574.topLeft,null,null,true);
                  }
                  else if(_loc22_.scaleV == 4 || _loc22_.scaleH == 4)
                  {
                     _loc24_ = _loc14_.width;
                     var _loc19_:int = _loc14_.height;
                     var _loc11_:int = _SafeStr_6574.width / _loc24_;
                     var _loc29_:int = _SafeStr_6574.height / _loc19_;
                     var _loc16_:int = _SafeStr_6574.width % _loc24_;
                     var _loc7_:int = _SafeStr_6574.height % _loc19_;
                     var _loc25_:Point = new Point(_SafeStr_6574.x,_SafeStr_6574.y);
                     var _loc18_:Rectangle = new Rectangle(0,0,_loc16_,_loc14_.height);
                     var _loc21_:Rectangle = new Rectangle(0,0,_loc14_.width,_loc7_);
                     _loc27_ = 0;
                     while(_loc27_ < _loc29_)
                     {
                        _loc25_.x = _SafeStr_6574.x;
                        _loc26_ = 0;
                        while(_loc26_ < _loc11_)
                        {
                           param2.copyPixels(_loc14_,_loc14_.rect,_loc25_,null,null,true);
                           _loc25_.x += _loc24_;
                           _loc26_++;
                        }
                        if(_loc16_ > 0)
                        {
                           param2.copyPixels(_loc14_,_loc18_,_loc25_,null,null,true);
                        }
                        _loc25_.y += _loc19_;
                        _loc27_++;
                     }
                     if(_loc7_ > 0)
                     {
                        _loc25_.x = _SafeStr_6574.x;
                        _loc27_ = 0;
                        while(_loc27_ < _loc11_)
                        {
                           param2.copyPixels(_loc14_,_loc21_,_loc25_,null,null,true);
                           _loc25_.x += _loc24_;
                           _loc27_++;
                        }
                     }
                  }
                  else if(_loc14_.width == 1 && _loc14_.height == 1)
                  {
                     _SafeStr_7007.a = _SafeStr_6574.width;
                     _SafeStr_7007.d = _SafeStr_6574.height;
                     _SafeStr_7007.tx = _SafeStr_6574.x;
                     _SafeStr_7007.ty = _SafeStr_6574.y;
                     param2.draw(_loc14_,_SafeStr_7007);
                  }
                  else
                  {
                     if(_SafeStr_6574.width < 1)
                     {
                        break;
                     }
                     if(_SafeStr_6574.height < 1)
                     {
                        break;
                     }
                     _SafeStr_7007.a = _SafeStr_6574.width / _loc14_.width;
                     _SafeStr_7007.d = _SafeStr_6574.height / _loc14_.height;
                     _SafeStr_7007.tx = 0;
                     _SafeStr_7007.ty = 0;
                     _loc17_ = new BitmapData(_SafeStr_6574.width,_SafeStr_6574.height,true,0);
                     _loc17_.draw(_loc14_,_SafeStr_7007);
                     param2.copyPixels(_loc17_,_loc17_.rect,_SafeStr_6574.topLeft,null,null,true);
                     _loc17_.dispose();
                  }
                  if(_loc12_ && _loc22_.colorize)
                  {
                     _loc14_.dispose();
                  }
               }
               _loc20_++;
            }
         }
      }
      
      protected function drawStaticLayoutEntity(param1:BitmapData, param2:Rectangle, param3:ISkinLayout, param4:SkinLayoutEntity, param5:ISkinTemplate, param6:ISkinTemplateEntity) : void
      {
         var _loc8_:Rectangle = param4.region.clone();
         _loc8_.x = _loc8_.x + param2.x;
         _loc8_.y += param2.y;
         switch(param6.type)
         {
            case "bitmap":
               var _loc7_:BitmapData = getBitmapFromCache(param5,param4.name);
               if(param4.scaleH == 1)
               {
                  _loc8_.x += param2.width - param3.width;
               }
               if(param4.scaleV == 1)
               {
                  _loc8_.y += param2.height - param3.height;
               }
               param1.copyPixels(null,null.rect,_loc8_.topLeft,null,null,true);
               break;
            case "fill":
               param1.fillRect(_loc8_,param4.color);
         }
      }
      
      protected function getBitmapFromCache(param1:ISkinTemplate, param2:String) : BitmapData
      {
         var _loc5_:String = null;
         _loc5_ = param2 + "@" + param1.name;
         var _loc3_:BitmapData = _bitmapCache[_loc5_];
         if(_loc3_ == null)
         {
            var _loc6_:ISkinTemplateEntity = param1.getChildByName(param2) as ISkinTemplateEntity;
            if(_loc6_ == null)
            {
               throw new Error("Template entity" + param2 + "not found!");
            }
            var _loc4_:BitmapData = param1.asset.content as BitmapData;
            if(_loc4_ == null)
            {
               throw new Error("Asset " + param1.asset + " not found!");
            }
            _loc3_ = new TrackedBitmapData(this,null.region.width,null.region.height,true);
            _loc3_.copyPixels(null,null.region,_SafeStr_9788);
            _bitmapCache[_loc5_] = _loc3_;
         }
         return _loc3_;
      }
      
      private function drawBorders(param1:BitmapData, param2:Rectangle, param3:uint) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = param2.bottom - 1;
         _loc4_ = param2.left;
         while(_loc4_ < param2.right - 1)
         {
            param1.setPixel32(_loc4_,0,param3);
            param1.setPixel32(_loc4_,_loc5_,param3);
            _loc4_++;
         }
         _loc5_ = param2.top;
         while(_loc5_ < param2.bottom - 1)
         {
            param1.setPixel32(0,_loc5_,param3);
            param1.setPixel32(_loc4_,_loc5_,param3);
            _loc5_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6357 = "_-L1T"
 * @identifier _SafeStr_6574 = "_-lx"
 * @identifier _SafeStr_7007 = "_-J25"
 * @identifier _SafeStr_7108 = "_-12I"
 * @identifier _SafeStr_7217 = "_-l13"
 * @identifier _SafeStr_7225 = "_-vM"
 * @identifier _SafeStr_9788 = "_-1f"
 */
