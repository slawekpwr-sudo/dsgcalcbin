.class Lcom/mob/tools/utils/c$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/utils/c;->d()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/c;


# direct methods
.method constructor <init>(Lcom/mob/tools/utils/c;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/mob/tools/utils/c$2;->a:Lcom/mob/tools/utils/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 121
    :try_start_0
    iget-object v1, p0, Lcom/mob/tools/utils/c$2;->a:Lcom/mob/tools/utils/c;

    invoke-static {v1}, Lcom/mob/tools/utils/c;->a(Lcom/mob/tools/utils/c;)Landroid/location/LocationManager;

    move-result-object v1

    new-instance v2, Lcom/mob/tools/utils/c$2$1;

    invoke-direct {v2, p0}, Lcom/mob/tools/utils/c$2$1;-><init>(Lcom/mob/tools/utils/c$2;)V

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->addGpsStatusListener(Landroid/location/GpsStatus$Listener;)Z

    .line 129
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    const-string v2, "[cl] rg sus < 31"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 131
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "[cl]"

    aput-object v4, v3, v0

    const-string v0, "%s"

    invoke-virtual {v2, v1, v0, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;Ljava/lang/Object;[Ljava/lang/Object;)I

    :goto_0
    return-void
.end method
