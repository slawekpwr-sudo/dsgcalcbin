.class Lorg/apache/tools/ant/taskdefs/Execute$WinNTCommandLauncher;
.super Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncherProxy;
.source "Execute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Execute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WinNTCommandLauncher"
.end annotation


# direct methods
.method constructor <init>(Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;)V
    .locals 0

    .line 940
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncherProxy;-><init>(Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;)V

    return-void
.end method


# virtual methods
.method public exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p4, :cond_1

    if-eqz p1, :cond_0

    .line 959
    invoke-virtual {p1}, Lorg/apache/tools/ant/Project;->getBaseDir()Ljava/io/File;

    move-result-object p4

    goto :goto_0

    .line 961
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/tools/ant/taskdefs/Execute$WinNTCommandLauncher;->exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    return-object p1

    .line 967
    :cond_1
    :goto_0
    array-length v0, p2

    const/4 v1, 0x6

    add-int/2addr v0, v1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "cmd"

    .line 969
    aput-object v3, v0, v2

    const/4 v3, 0x1

    const-string v4, "/c"

    .line 970
    aput-object v4, v0, v3

    const/4 v3, 0x2

    const-string v4, "cd"

    .line 971
    aput-object v4, v0, v3

    const/4 v3, 0x3

    const-string v4, "/d"

    .line 972
    aput-object v4, v0, v3

    const/4 v3, 0x4

    .line 973
    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p4

    aput-object p4, v0, v3

    const/4 p4, 0x5

    const-string v3, "&&"

    .line 974
    aput-object v3, v0, p4

    .line 976
    array-length p4, p2

    invoke-static {p2, v2, v0, v1, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 978
    invoke-virtual {p0, p1, v0, p3}, Lorg/apache/tools/ant/taskdefs/Execute$WinNTCommandLauncher;->exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    return-object p1
.end method
