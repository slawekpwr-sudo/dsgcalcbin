.class public Lio/rong/imkit/plugin/location/AMapRealTimeActivity;
.super Lio/rong/imkit/RongBaseNoActionbarActivity;
.source "AMapRealTimeActivity.java"

# interfaces
.implements Lio/rong/imkit/plugin/location/ILocationChangedListener;
.implements Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AMapRealTimeActivity"


# instance fields
.field private mAMap:Lcom/amap/api/maps2d/AMap;

.field private mAMapView:Lcom/amap/api/maps2d/MapView;

.field private mHandler:Landroid/os/Handler;

.field private mHasAnimate:Z

.field private mParticipants:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTitleBar:Landroid/view/ViewGroup;

.field private mUserTargetMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;",
            ">;"
        }
    .end annotation
.end field

.field private mUserText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;DDLjava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct/range {p0 .. p5}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->updateParticipantMarker(DDLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)Ljava/util/Map;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)Lcom/amap/api/maps2d/AMap;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mTitleBar:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)Landroid/widget/TextView;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserText:Landroid/widget/TextView;

    return-object p0
.end method

.method private createDisplayImageOptions(I)Lio/rong/imageloader/core/DisplayImageOptions;
    .locals 2

    .line 192
    new-instance v0, Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    invoke-direct {v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;-><init>()V

    if-eqz p1, :cond_0

    .line 194
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 195
    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->showImageOnLoading(Landroid/graphics/drawable/Drawable;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    .line 196
    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->showImageForEmptyUri(Landroid/graphics/drawable/Drawable;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    .line 197
    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->showImageOnFail(Landroid/graphics/drawable/Drawable;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    .line 199
    :cond_0
    new-instance p1, Lio/rong/imageloader/core/display/CircleBitmapDisplayer;

    invoke-direct {p1}, Lio/rong/imageloader/core/display/CircleBitmapDisplayer;-><init>()V

    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->displayer(Lio/rong/imageloader/core/display/BitmapDisplayer;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    const/4 p1, 0x0

    .line 200
    invoke-virtual {v0, p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->resetViewBeforeLoading(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    const/4 v0, 0x1

    .line 201
    invoke-virtual {p1, v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->cacheInMemory(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 202
    invoke-virtual {p1, v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->cacheOnDisk(Z)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 203
    invoke-virtual {p1, v0}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->bitmapConfig(Landroid/graphics/Bitmap$Config;)Lio/rong/imageloader/core/DisplayImageOptions$Builder;

    move-result-object p1

    .line 204
    invoke-virtual {p1}, Lio/rong/imageloader/core/DisplayImageOptions$Builder;->build()Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object p1

    return-object p1
.end method

.method private createUserTargetById(Ljava/lang/String;)Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;
    .locals 6

    .line 256
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 257
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    return-object p1

    .line 259
    :cond_0
    new-instance v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;-><init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1;)V

    .line 262
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    .line 263
    iget-object v2, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 264
    iget-object v2, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    new-instance v3, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$4;

    invoke-direct {v3, p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$4;-><init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x42200000    # 40.0f

    mul-float v3, v3, v2

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    float-to-int v3, v3

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v2, v2, v5

    add-float/2addr v2, v4

    float-to-int v2, v2

    .line 279
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 280
    iget-object v3, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    iget-object v3, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    invoke-virtual {v3, v2, v2, v2, v2}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 282
    iget-object v2, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    invoke-direct {p0, v2, v1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->setAvatar(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 283
    iget-object v2, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mTitleBar:Landroid/view/ViewGroup;

    iget-object v3, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 286
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v3, Lio/rong/imkit/R$layout;->rc_icon_rt_location_marker:I

    invoke-virtual {v2, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x1020007

    .line 287
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    const v5, 0x1020006

    .line 289
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    .line 290
    invoke-direct {p0, v5, v1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->setAvatar(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 291
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 292
    sget p1, Lio/rong/imkit/R$drawable;->rc_rt_loc_myself:I

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 294
    :cond_1
    sget p1, Lio/rong/imkit/R$drawable;->rc_rt_loc_other:I

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 296
    :goto_0
    new-instance p1, Lcom/amap/api/maps2d/model/MarkerOptions;

    invoke-direct {p1}, Lcom/amap/api/maps2d/model/MarkerOptions;-><init>()V

    invoke-virtual {p1, v4, v4}, Lcom/amap/api/maps2d/model/MarkerOptions;->anchor(FF)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object p1

    invoke-static {v2}, Lcom/amap/api/maps2d/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps2d/model/BitmapDescriptor;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps2d/model/MarkerOptions;->icon(Lcom/amap/api/maps2d/model/BitmapDescriptor;)Lcom/amap/api/maps2d/model/MarkerOptions;

    move-result-object p1

    .line 297
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    invoke-virtual {v1, p1}, Lcom/amap/api/maps2d/AMap;->addMarker(Lcom/amap/api/maps2d/model/MarkerOptions;)Lcom/amap/api/maps2d/model/Marker;

    move-result-object p1

    iput-object p1, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetMarker:Lcom/amap/api/maps2d/model/Marker;

    return-object v0
.end method

.method private drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    .line 209
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    .line 210
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 211
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_0

    :cond_0
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 212
    :goto_0
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 213
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v4, 0x0

    .line 214
    invoke-virtual {p1, v4, v4, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 215
    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v2
.end method

.method private initMap()V
    .locals 4

    .line 114
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/MapView;->getMap()Lcom/amap/api/maps2d/AMap;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    .line 115
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/AMap;->getUiSettings()Lcom/amap/api/maps2d/UiSettings;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/UiSettings;->setMyLocationButtonEnabled(Z)V

    .line 116
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/AMap;->setMapType(I)V

    .line 118
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 119
    invoke-direct {p0, v1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->createUserTargetById(Ljava/lang/String;)Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    move-result-object v2

    .line 120
    iget-object v3, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v2

    invoke-virtual {v2, v1, p0}, Lio/rong/imkit/plugin/location/LocationManager;->getUserInfo(Ljava/lang/String;Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;)V

    .line 122
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->updateParticipantTitleText()V

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41880000    # 17.0f

    .line 124
    invoke-static {v0}, Lcom/amap/api/maps2d/CameraUpdateFactory;->zoomTo(F)Lcom/amap/api/maps2d/CameraUpdate;

    move-result-object v0

    .line 125
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/amap/api/maps2d/AMap;->animateCamera(Lcom/amap/api/maps2d/CameraUpdate;Lcom/amap/api/maps2d/AMap$CancelableCallback;)V

    return-void
.end method

.method private removeParticipantMarker(Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;)V
    .locals 0

    .line 349
    iget-object p1, p1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetMarker:Lcom/amap/api/maps2d/model/Marker;

    invoke-virtual {p1}, Lcom/amap/api/maps2d/model/Marker;->remove()V

    return-void
.end method

.method private removeParticipantTitleIcon(Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;)V
    .locals 2

    .line 302
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$5;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$5;-><init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private setAvatar(Landroid/widget/ImageView;Ljava/lang/String;)V
    .locals 7

    if-nez p2, :cond_0

    .line 220
    sget v0, Lio/rong/imkit/R$drawable;->rc_ext_realtime_default_avatar:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->createDisplayImageOptions(I)Lio/rong/imageloader/core/DisplayImageOptions;

    move-result-object v4

    .line 221
    new-instance v3, Lio/rong/imageloader/core/imageaware/ImageViewAware;

    invoke-direct {v3, p1}, Lio/rong/imageloader/core/imageaware/ImageViewAware;-><init>(Landroid/widget/ImageView;)V

    if-nez p2, :cond_1

    const/4 p1, 0x0

    .line 223
    invoke-virtual {v4, p1}, Lio/rong/imageloader/core/DisplayImageOptions;->getImageForEmptyUri(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 225
    :try_start_0
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 226
    invoke-virtual {v4}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p2

    sget-object v0, Lio/rong/imageloader/core/assist/LoadedFrom;->DISC_CACHE:Lio/rong/imageloader/core/assist/LoadedFrom;

    invoke-interface {p2, p1, v3, v0}, Lio/rong/imageloader/core/display/BitmapDisplayer;->display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 228
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 231
    :cond_1
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imageloader/core/ImageLoader;->getDiskCache()Lio/rong/imageloader/cache/disc/DiskCache;

    move-result-object p1

    invoke-interface {p1, p2}, Lio/rong/imageloader/cache/disc/DiskCache;->get(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    .line 232
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 233
    invoke-static {}, Lio/rong/imageloader/core/ImageLoader;->getInstance()Lio/rong/imageloader/core/ImageLoader;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p2

    invoke-virtual/range {v1 .. v6}, Lio/rong/imageloader/core/ImageLoader;->displayImage(Ljava/lang/String;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/DisplayImageOptions;Lio/rong/imageloader/core/listener/ImageLoadingListener;Lio/rong/imageloader/core/listener/ImageLoadingProgressListener;)V

    goto :goto_1

    .line 236
    :cond_2
    :try_start_1
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    .line 237
    iput v0, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 238
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 239
    invoke-virtual {v4}, Lio/rong/imageloader/core/DisplayImageOptions;->getDisplayer()Lio/rong/imageloader/core/display/BitmapDisplayer;

    move-result-object p2

    sget-object v0, Lio/rong/imageloader/core/assist/LoadedFrom;->DISC_CACHE:Lio/rong/imageloader/core/assist/LoadedFrom;

    invoke-interface {p2, p1, v3, v0}, Lio/rong/imageloader/core/display/BitmapDisplayer;->display(Landroid/graphics/Bitmap;Lio/rong/imageloader/core/imageaware/ImageAware;Lio/rong/imageloader/core/assist/LoadedFrom;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 241
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private updateParticipantMarker(DDLjava/lang/String;)V
    .locals 2

    .line 326
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v0, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    if-nez v0, :cond_0

    .line 328
    invoke-direct {p0, p5}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->createUserTargetById(Ljava/lang/String;)Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    move-result-object v0

    .line 329
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v1, p5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v1

    invoke-virtual {v1, p5, p0}, Lio/rong/imkit/plugin/location/LocationManager;->getUserInfo(Ljava/lang/String;Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;)V

    .line 331
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    invoke-virtual {v1, p5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 332
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    invoke-virtual {v1, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 336
    :cond_0
    iget-object v0, v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetMarker:Lcom/amap/api/maps2d/model/Marker;

    new-instance v1, Lcom/amap/api/maps2d/model/LatLng;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    invoke-virtual {v0, v1}, Lcom/amap/api/maps2d/model/Marker;->setPosition(Lcom/amap/api/maps2d/model/LatLng;)V

    .line 337
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->updateParticipantTitleText()V

    .line 338
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_1

    iget-boolean p5, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mHasAnimate:Z

    if-nez p5, :cond_1

    const-wide/16 v0, 0x0

    cmpl-double p5, p1, v0

    if-eqz p5, :cond_1

    cmpl-double p5, p3, v0

    if-eqz p5, :cond_1

    .line 342
    new-instance p5, Lcom/amap/api/maps2d/model/LatLng;

    invoke-direct {p5, p1, p2, p3, p4}, Lcom/amap/api/maps2d/model/LatLng;-><init>(DD)V

    invoke-static {p5}, Lcom/amap/api/maps2d/CameraUpdateFactory;->changeLatLng(Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/CameraUpdate;

    move-result-object p1

    .line 343
    iget-object p2, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMap:Lcom/amap/api/maps2d/AMap;

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Lcom/amap/api/maps2d/AMap;->animateCamera(Lcom/amap/api/maps2d/CameraUpdate;Lcom/amap/api/maps2d/AMap$CancelableCallback;)V

    const/4 p1, 0x1

    .line 344
    iput-boolean p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mHasAnimate:Z

    :cond_1
    return-void
.end method

.method private updateParticipantTitleText()V
    .locals 2

    .line 311
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$6;

    invoke-direct {v1, p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$6;-><init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 63
    invoke-super {p0, p1}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onCreate(Landroid/os/Bundle;)V

    .line 64
    sget v0, Lio/rong/imkit/R$layout;->rc_location_real_time_activity:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->setContentView(I)V

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mHandler:Landroid/os/Handler;

    .line 66
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    .line 67
    sget v0, Lio/rong/imkit/R$id;->rc_ext_amap:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps2d/MapView;

    iput-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    .line 68
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps2d/MapView;->onCreate(Landroid/os/Bundle;)V

    .line 69
    sget p1, Lio/rong/imkit/R$id;->rc_toolbar_close:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 70
    new-instance v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$1;-><init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    sget p1, Lio/rong/imkit/R$id;->rc_toolbar_hide:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 87
    new-instance v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$2;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$2;-><init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    sget p1, Lio/rong/imkit/R$id;->rc_user_icons:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mTitleBar:Landroid/view/ViewGroup;

    .line 94
    sget p1, Lio/rong/imkit/R$id;->rc_user_text:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserText:Landroid/widget/TextView;

    .line 96
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "participants"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    .line 97
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    if-nez p1, :cond_0

    .line 98
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    .line 99
    iget-object p1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    :cond_0
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->initMap()V

    .line 103
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/imkit/plugin/location/LocationManager;->setLocationChangedListener(Lio/rong/imkit/plugin/location/ILocationChangedListener;)V

    .line 104
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$3;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$3;-><init>(Lio/rong/imkit/plugin/location/AMapRealTimeActivity;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/location/LocationManager;->setMyLocationChangedListener(Lio/rong/imkit/plugin/location/IMyLocationChangedListener;)V

    .line 110
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object p1

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/location/LocationManager;->updateMyLocationInLoop(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "AMapRealTimeActivity"

    const-string v1, "onDestroy()"

    .line 249
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mAMapView:Lcom/amap/api/maps2d/MapView;

    invoke-virtual {v0}, Lcom/amap/api/maps2d/MapView;->onDestroy()V

    .line 251
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/location/LocationManager;->setLocationChangedListener(Lio/rong/imkit/plugin/location/ILocationChangedListener;)V

    .line 252
    invoke-super {p0}, Lio/rong/imkit/RongBaseNoActionbarActivity;->onDestroy()V

    return-void
.end method

.method public onError(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V
    .locals 1

    .line 181
    sget p1, Lio/rong/imkit/R$string;->rc_network_exception:I

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 182
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/LocationManager;->quitLocationSharing()V

    .line 183
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->finish()V

    return-void
.end method

.method public onGotUserInfo(Lio/rong/imlib/model/UserInfo;)V
    .locals 7

    .line 130
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v0

    .line 131
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    if-eqz v1, :cond_3

    .line 133
    iget-object v2, v1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v4

    :goto_0
    invoke-direct {p0, v2, v3}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->setAvatar(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 135
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v3, Lio/rong/imkit/R$layout;->rc_icon_rt_location_marker:I

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v3, 0x1020006

    .line 136
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    const v5, 0x1020007

    .line 137
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    .line 138
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_1
    invoke-direct {p0, v3, v4}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->setAvatar(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 139
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 140
    sget p1, Lio/rong/imkit/R$drawable;->rc_rt_loc_myself:I

    invoke-virtual {v5, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 142
    :cond_2
    sget p1, Lio/rong/imkit/R$drawable;->rc_rt_loc_other:I

    invoke-virtual {v5, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 144
    :goto_1
    iget-object p1, v1, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;->targetMarker:Lcom/amap/api/maps2d/model/Marker;

    invoke-static {v2}, Lcom/amap/api/maps2d/model/BitmapDescriptorFactory;->fromView(Landroid/view/View;)Lcom/amap/api/maps2d/model/BitmapDescriptor;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps2d/model/Marker;->setIcon(Lcom/amap/api/maps2d/model/BitmapDescriptor;)V

    :cond_3
    return-void
.end method

.method public onLocationChanged(DDLjava/lang/String;)V
    .locals 0

    .line 150
    invoke-direct/range {p0 .. p5}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->updateParticipantMarker(DDLjava/lang/String;)V

    return-void
.end method

.method public onParticipantJoinSharing(Ljava/lang/String;)V
    .locals 2

    .line 155
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-void

    .line 158
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 159
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    :cond_1
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->createUserTargetById(Ljava/lang/String;)Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    move-result-object v0

    .line 162
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lio/rong/imkit/plugin/location/LocationManager;->getUserInfo(Ljava/lang/String;Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;)V

    .line 164
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->updateParticipantTitleText()V

    return-void
.end method

.method public onParticipantQuitSharing(Ljava/lang/String;)V
    .locals 2

    .line 169
    iget-object v0, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;

    .line 170
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mParticipants:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    if-eqz v0, :cond_0

    .line 172
    iget-object v1, p0, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->mUserTargetMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    invoke-direct {p0, v0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->removeParticipantTitleIcon(Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;)V

    .line 174
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->updateParticipantTitleText()V

    .line 175
    invoke-direct {p0, v0}, Lio/rong/imkit/plugin/location/AMapRealTimeActivity;->removeParticipantMarker(Lio/rong/imkit/plugin/location/AMapRealTimeActivity$UserTarget;)V

    :cond_0
    return-void
.end method

.method public onSharingTerminated()V
    .locals 0

    return-void
.end method
