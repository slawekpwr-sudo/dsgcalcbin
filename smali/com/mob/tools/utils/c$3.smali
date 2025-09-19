.class Lcom/mob/tools/utils/c$3;
.super Landroid/location/GnssStatus$Callback;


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

    .line 137
    iput-object p1, p0, Lcom/mob/tools/utils/c$3;->a:Lcom/mob/tools/utils/c;

    invoke-direct {p0}, Landroid/location/GnssStatus$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onSatelliteStatusChanged(Landroid/location/GnssStatus;)V
    .locals 0

    .line 140
    invoke-super {p0, p1}, Landroid/location/GnssStatus$Callback;->onSatelliteStatusChanged(Landroid/location/GnssStatus;)V

    .line 141
    iget-object p1, p0, Lcom/mob/tools/utils/c$3;->a:Lcom/mob/tools/utils/c;

    invoke-static {p1}, Lcom/mob/tools/utils/c;->b(Lcom/mob/tools/utils/c;)V

    return-void
.end method
