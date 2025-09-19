.class Lcn/sharesdk/wechat/utils/j$3;
.super Ljava/lang/Object;
.source "WechatCore.java"

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/sharesdk/wechat/utils/j;->a(Lcn/sharesdk/framework/ShareSDKCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcn/sharesdk/framework/ShareSDKCallback;

.field final synthetic b:Lcn/sharesdk/wechat/utils/j;


# direct methods
.method constructor <init>(Lcn/sharesdk/wechat/utils/j;Lcn/sharesdk/framework/ShareSDKCallback;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcn/sharesdk/wechat/utils/j$3;->b:Lcn/sharesdk/wechat/utils/j;

    iput-object p2, p0, Lcn/sharesdk/wechat/utils/j$3;->a:Lcn/sharesdk/framework/ShareSDKCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [I

    .line 255
    invoke-virtual {p1, v1}, Lcom/mob/tools/utils/DH$DHResponse;->getPInfoForce([I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 256
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "wechat versionName ==>> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcn/sharesdk/framework/utils/SSDKLog;->b(Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 258
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Throwable;)I

    const-string p1, "0"

    :goto_0
    const-string v1, "_"

    .line 262
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v0

    const-string v1, "\\."

    .line 263
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 264
    array-length v1, p1

    new-array v1, v1, [I

    const/4 v2, 0x0

    .line 265
    :goto_1
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 267
    :try_start_1
    aget-object v3, p1, v2

    invoke-static {v3}, Lcom/mob/tools/utils/ResHelper;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v1, v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v3

    .line 269
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->b()Lcn/sharesdk/framework/utils/SSDKLog;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Ljava/lang/Throwable;)I

    .line 270
    aput v0, v1, v2

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 275
    :cond_0
    array-length p1, v1

    const/4 v2, 0x4

    if-lt p1, v2, :cond_2

    .line 276
    aget p1, v1, v0

    const/4 v2, 0x6

    if-ne p1, v2, :cond_1

    const/4 p1, 0x1

    aget v2, v1, p1

    if-nez v2, :cond_1

    const/4 v2, 0x2

    aget v3, v1, v2

    if-ne v3, v2, :cond_1

    const/4 v2, 0x3

    aget v1, v1, v2

    const/16 v2, 0x38

    if-gt v1, v2, :cond_1

    .line 277
    iget-object v0, p0, Lcn/sharesdk/wechat/utils/j$3;->a:Lcn/sharesdk/framework/ShareSDKCallback;

    if-eqz v0, :cond_3

    .line 278
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcn/sharesdk/framework/ShareSDKCallback;->onCallback(Ljava/lang/Object;)V

    goto :goto_3

    .line 281
    :cond_1
    iget-object p1, p0, Lcn/sharesdk/wechat/utils/j$3;->a:Lcn/sharesdk/framework/ShareSDKCallback;

    if-eqz p1, :cond_3

    .line 282
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lcn/sharesdk/framework/ShareSDKCallback;->onCallback(Ljava/lang/Object;)V

    goto :goto_3

    .line 286
    :cond_2
    iget-object p1, p0, Lcn/sharesdk/wechat/utils/j$3;->a:Lcn/sharesdk/framework/ShareSDKCallback;

    if-eqz p1, :cond_3

    .line 287
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Lcn/sharesdk/framework/ShareSDKCallback;->onCallback(Ljava/lang/Object;)V

    :cond_3
    :goto_3
    return-void
.end method
