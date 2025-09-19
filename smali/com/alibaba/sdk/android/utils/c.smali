.class public Lcom/alibaba/sdk/android/utils/c;
.super Ljava/lang/Object;
.source "DataTracker.java"


# instance fields
.field private b:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/alibaba/sdk/android/utils/c;->b:Z

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Application;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public sendCustomHit(Ljava/lang/String;JLjava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p1, "Utils:DataTracker"

    const-string p2, "no ut version, do nothing"

    .line 19
    invoke-static {p1, p2}, Lcom/alibaba/sdk/android/utils/d;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
