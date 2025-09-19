.class public Lcom/umeng/union/UMUnionConstants;
.super Ljava/lang/Object;
.source "UMUnionConstants.java"


# static fields
.field public static final AD_EVENT_ENDPOINT:Ljava/lang/String;

.field public static final AD_REQUEST_ENDPOINT:Ljava/lang/String;

.field public static final DEV:Z = false

.field public static final HOST_AD:Ljava/lang/String; = "dsp.ads.umeng.com"

.field public static final NOTIFICATION_CHANNEL_ID:Ljava/lang/String; = "banner"

.field private static final SCHEME:Ljava/lang/String; = "https"

.field public static final SDK_VERSION:Ljava/lang/String; = "1.2.1"

.field public static sNotificationChannelName:Ljava/lang/String;

.field public static sNotificationSmallIcon:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "://"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "dsp.ads.umeng.com"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/api/v2/rq"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/union/UMUnionConstants;->AD_REQUEST_ENDPOINT:Ljava/lang/String;

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/api/v2/evt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/union/UMUnionConstants;->AD_EVENT_ENDPOINT:Ljava/lang/String;

    const-string v0, "banner"

    .line 9
    sput-object v0, Lcom/umeng/union/UMUnionConstants;->sNotificationChannelName:Ljava/lang/String;

    const-string/jumbo v0, "umeng_push_notification_default_small_icon"

    .line 12
    sput-object v0, Lcom/umeng/union/UMUnionConstants;->sNotificationSmallIcon:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
