.class public Lio/rong/imkit/model/Event$CSTerminateEvent;
.super Ljava/lang/Object;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/model/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CSTerminateEvent"
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 981
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 982
    iput-object p1, p0, Lio/rong/imkit/model/Event$CSTerminateEvent;->activity:Landroid/app/Activity;

    .line 983
    iput-object p2, p0, Lio/rong/imkit/model/Event$CSTerminateEvent;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getActivity()Landroid/app/Activity;
    .locals 1

    .line 989
    iget-object v0, p0, Lio/rong/imkit/model/Event$CSTerminateEvent;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 986
    iget-object v0, p0, Lio/rong/imkit/model/Event$CSTerminateEvent;->text:Ljava/lang/String;

    return-object v0
.end method
