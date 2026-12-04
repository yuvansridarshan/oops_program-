// Yuvan Sri Darshan SA
// 2117250020532

import java.rmi.*;

public interface TaskService extends Remote {
	String executeTask(String clientId, int duration) throws RemoteException;
}
