.class Lcom/mob/commons/a/f$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/f;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/a/f;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/f;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mob/commons/a/f$1;->a:Lcom/mob/commons/a/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 5

    .line 40
    :try_start_0
    iget-object v0, p0, Lcom/mob/commons/a/f$1;->a:Lcom/mob/commons/a/f;

    iget-object v1, p0, Lcom/mob/commons/a/f$1;->a:Lcom/mob/commons/a/f;

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getBatteryState()Ljava/util/HashMap;

    move-result-object v2

    .line 41
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getScreenBrightness()I

    move-result v3

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getScreenBrightnessMode()I

    move-result p1

    .line 40
    invoke-static {v1, v2, v3, p1}, Lcom/mob/commons/a/f;->a(Lcom/mob/commons/a/f;Ljava/util/HashMap;II)J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/mob/commons/a/f;->a(Lcom/mob/commons/a/f;J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
