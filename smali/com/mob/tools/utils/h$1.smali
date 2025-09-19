.class Lcom/mob/tools/utils/h$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/utils/h;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/h;


# direct methods
.method constructor <init>(Lcom/mob/tools/utils/h;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/mob/tools/utils/h$1;->a:Lcom/mob/tools/utils/h;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 33
    invoke-static {}, Lcom/mob/tools/utils/h;->a()Lcom/mob/tools/utils/h;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mob/tools/utils/h;->a(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
