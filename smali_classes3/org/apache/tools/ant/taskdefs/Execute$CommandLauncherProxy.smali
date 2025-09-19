.class Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncherProxy;
.super Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;
.source "Execute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Execute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CommandLauncherProxy"
.end annotation


# instance fields
.field private myLauncher:Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;)V
    .locals 1

    const/4 v0, 0x0

    .line 859
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;-><init>(Lorg/apache/tools/ant/taskdefs/Execute$1;)V

    .line 860
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncherProxy;->myLauncher:Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;

    return-void
.end method


# virtual methods
.method public exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 875
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncherProxy;->myLauncher:Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;

    invoke-virtual {v0, p1, p2, p3}, Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;->exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    return-object p1
.end method
