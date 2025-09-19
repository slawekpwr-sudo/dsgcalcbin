.class Lcom/mob/tools/utils/c$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/GpsStatus$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/utils/c$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/c$2;


# direct methods
.method constructor <init>(Lcom/mob/tools/utils/c$2;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/mob/tools/utils/c$2$1;->a:Lcom/mob/tools/utils/c$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGpsStatusChanged(I)V
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 125
    iget-object p1, p0, Lcom/mob/tools/utils/c$2$1;->a:Lcom/mob/tools/utils/c$2;

    iget-object p1, p1, Lcom/mob/tools/utils/c$2;->a:Lcom/mob/tools/utils/c;

    invoke-static {p1}, Lcom/mob/tools/utils/c;->b(Lcom/mob/tools/utils/c;)V

    :cond_0
    return-void
.end method
