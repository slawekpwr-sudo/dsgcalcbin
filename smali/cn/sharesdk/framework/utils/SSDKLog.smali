.class public Lcn/sharesdk/framework/utils/SSDKLog;
.super Ljava/lang/Object;
.source "SSDKLog.java"


# static fields
.field private static a:Lcn/sharesdk/framework/utils/SSDKLog;

.field private static b:Lcom/mob/tools/log/NLog;


# instance fields
.field private final c:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 13
    iput v0, p0, Lcn/sharesdk/framework/utils/SSDKLog;->c:I

    .line 16
    invoke-static {}, Lcn/sharesdk/framework/utils/SSDKLog;->a()Lcom/mob/tools/log/NLog;

    return-void
.end method

.method public static a()Lcom/mob/tools/log/NLog;
    .locals 3

    .line 20
    sget v0, Lcn/sharesdk/framework/ShareSDK;->SDK_VERSION_CODE:I

    const-string v1, "SHARESDK"

    const-string v2, "cn.sharesdk"

    invoke-static {v1, v0, v2}, Lcom/mob/tools/log/NLog;->getInstance(Ljava/lang/String;ILjava/lang/String;)Lcom/mob/tools/log/NLog;

    move-result-object v0

    sput-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    .line 21
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    return-object v0
.end method

.method private a(Lcom/mob/tools/log/NLog;)Z
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public static b()Lcn/sharesdk/framework/utils/SSDKLog;
    .locals 1

    .line 25
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->a:Lcn/sharesdk/framework/utils/SSDKLog;

    if-nez v0, :cond_0

    .line 26
    new-instance v0, Lcn/sharesdk/framework/utils/SSDKLog;

    invoke-direct {v0}, Lcn/sharesdk/framework/utils/SSDKLog;-><init>()V

    sput-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->a:Lcn/sharesdk/framework/utils/SSDKLog;

    .line 28
    :cond_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->a:Lcn/sharesdk/framework/utils/SSDKLog;

    return-object v0
.end method


# virtual methods
.method public final varargs a(Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 2

    .line 74
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1, p2}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Object;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final a(Ljava/lang/String;)I
    .locals 3

    .line 124
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x5

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, p1, v2}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Object;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final a(Ljava/lang/Throwable;)I
    .locals 2

    .line 64
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 65
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Throwable;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final varargs a(Ljava/lang/Throwable;Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 2

    .line 84
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 85
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Throwable;Ljava/lang/Object;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final varargs b(Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 2

    .line 104
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 105
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1, p2}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Object;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final b(Ljava/lang/String;)I
    .locals 3

    .line 164
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x4

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, p1, v2}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Object;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final b(Ljava/lang/Throwable;)I
    .locals 2

    .line 94
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Throwable;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final varargs b(Ljava/lang/Throwable;Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 2

    .line 114
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 115
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Throwable;Ljava/lang/Object;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final varargs c(Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 2

    .line 154
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 155
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1, p2}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Object;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final c(Ljava/lang/Throwable;)I
    .locals 2

    .line 134
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 135
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Throwable;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final varargs d(Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 2

    .line 194
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1, p2}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Object;[Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public final d(Ljava/lang/Throwable;)I
    .locals 2

    .line 174
    :try_start_0
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    invoke-direct {p0, v0}, Lcn/sharesdk/framework/utils/SSDKLog;->a(Lcom/mob/tools/log/NLog;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 175
    sget-object v0, Lcn/sharesdk/framework/utils/SSDKLog;->b:Lcom/mob/tools/log/NLog;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p1}, Lcom/mob/tools/log/NLog;->log(ILjava/lang/Throwable;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, -0x1

    return p1
.end method
